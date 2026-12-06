// Dart imports:
import 'dart:math';

// Package imports:
import 'package:injectable/injectable.dart';

// Project imports:
import 'package:interview_practice/features/content/domain/entities/question.dart';
import 'package:interview_practice/features/content/domain/repositories/content_repository.dart';
import 'package:interview_practice/features/practice/domain/entities/session_result.dart';
import 'package:interview_practice/features/practice/domain/repositories/practice_repository.dart';

/// Picks the questions of a mock interview from a roadmap's pool:
/// - questions never answered first, then last answered wrong, then
///   self-checked, and last answered right (random within each group), so
///   repeated runs keep bringing new questions;
/// - Middle/Senior only for Premium learners;
/// - topics taken in turn so every topic is asked about;
/// - about [selfExplainShare] open questions (answered aloud, then
///   self-graded against the key points);
/// - with a target level: about [targetShare] at that level and the rest
///   split between the level below and above it;
/// - ordered from easy to hard, open questions last within a level, like a
///   real interview (warm-up, core, deep dive, scenarios).
@injectable
class PickMockInterview {
  static const double selfExplainShare = 0.3;
  static const double targetShare = 0.5;

  final ContentRepository _contentRepository;
  final PracticeRepository _practiceRepository;

  PickMockInterview(this._contentRepository, this._practiceRepository);

  Future<List<String>> call(
    Iterable<String> candidateIds, {
    required int count,
    required bool includePremium,
    QuestionLevel? targetLevel,
    Random? random,
  }) async {
    final catalog = (await _contentRepository.loadCatalog()).value;
    if (catalog == null) return const [];
    final rng = random ?? Random();
    final priorities = await _priorities();
    final tiers = <int, List<Question>>{};
    for (final id in candidateIds.toSet()) {
      if (catalog.questionById(id) case final question?
          when includePremium || !question.level.isPremium) {
        tiers.putIfAbsent(priorities[id] ?? 0, () => []).add(question);
      }
    }
    final candidates = [
      for (final tier in tiers.keys.toList()..sort())
        ...(tiers[tier]!..shuffle(rng)),
    ];
    if (candidates.length <= count) return _ordered(candidates);
    if (targetLevel == null) return _ordered(_pick(candidates, count));

    final byLevel = <QuestionLevel, List<Question>>{};
    for (final question in candidates) {
      byLevel.putIfAbsent(question.level, () => []).add(question);
    }
    final target = targetLevel.index;
    final neighbors = [
      for (final index in [target - 1, target + 1])
        if (index >= 0 && index < QuestionLevel.values.length)
          QuestionLevel.values[index],
    ];
    final targetCount = neighbors.isEmpty
        ? count
        : (count * targetShare).round();
    final picked = <Question>[
      ..._pick(byLevel[targetLevel] ?? const [], targetCount),
    ];
    for (final (index, level) in neighbors.indexed) {
      final left = neighbors.length - index;
      final share = ((count - targetCount) / neighbors.length).round();
      final quota = left == 1 ? count - picked.length : share;
      picked.addAll(_pick(byLevel[level] ?? const [], quota));
    }
    if (picked.length < count) {
      // A level ran short: fill from the closest levels first.
      final rest = candidates.where((q) => !picked.contains(q)).toList()
        ..sort(
          (a, b) => (a.level.index - target)
              .abs()
              .compareTo((b.level.index - target).abs()),
        );
      picked.addAll(rest.take(count - picked.length));
    }
    return _ordered(picked);
  }

  /// Rank of each answered question by its latest outcome: 1 wrong or
  /// skipped, 2 self-checked, 3 right. Unanswered questions are 0.
  Future<Map<String, int>> _priorities() async {
    final priorities = <String, int>{};
    // Oldest first: later results overwrite earlier ones.
    for (final result in await _practiceRepository.getResults()) {
      for (final item in result.items) {
        priorities[item.questionId] = switch (item.status) {
          AnswerStatus.incorrect || AnswerStatus.skipped => 1,
          AnswerStatus.selfCheck => 2,
          AnswerStatus.correct => 3,
        };
      }
    }
    return priorities;
  }

  /// [count] questions of [candidates] with the open share and topic spread.
  List<Question> _pick(List<Question> candidates, int count) {
    if (count <= 0) return const [];
    if (candidates.length <= count) return [...candidates];
    final openTarget = (count * selfExplainShare).round();
    final open = candidates
        .where((q) => q.type == QuestionType.selfExplain)
        .toList();
    final graded = candidates
        .where((q) => q.type != QuestionType.selfExplain)
        .toList();
    final picked = [
      ..._byTopic(open, min(openTarget, open.length)),
    ];
    picked.addAll(_byTopic(graded, count - picked.length));
    if (picked.length < count) {
      // Not enough graded questions: fill with remaining open ones.
      picked.addAll(
        open.where((q) => !picked.contains(q)).take(count - picked.length),
      );
    }
    return picked;
  }

  /// Round-robin over topics so no topic is skipped when possible.
  List<Question> _byTopic(List<Question> questions, int count) {
    final byTopic = <String, List<Question>>{};
    for (final question in questions) {
      byTopic
          .putIfAbsent('${question.trackId}.${question.topicId}', () => [])
          .add(question);
    }
    final queues = byTopic.values.toList();
    final picked = <Question>[];
    var index = 0;
    while (picked.length < count && queues.any((q) => q.isNotEmpty)) {
      final queue = queues[index % queues.length];
      if (queue.isNotEmpty) picked.add(queue.removeAt(0));
      index++;
    }
    return picked;
  }

  List<String> _ordered(List<Question> questions) {
    int open(Question q) => q.type == QuestionType.selfExplain ? 1 : 0;
    final sorted = [...questions]..sort((a, b) {
        final byLevel = a.level.index.compareTo(b.level.index);
        return byLevel != 0 ? byLevel : open(a).compareTo(open(b));
      });
    return [for (final question in sorted) question.id];
  }
}
