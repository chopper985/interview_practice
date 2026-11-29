// Dart imports:
import 'dart:math';

// Package imports:
import 'package:injectable/injectable.dart';

// Project imports:
import 'package:interview_practice/features/content/domain/entities/question.dart';
import 'package:interview_practice/features/content/domain/repositories/content_repository.dart';

/// Picks the questions of a mock interview from a roadmap's pool:
/// - Middle/Senior only for Premium learners;
/// - topics taken in turn so every topic is asked about;
/// - about [selfExplainShare] open questions (answered aloud, then
///   self-graded against the key points);
/// - ordered from easy to hard, like a real interview.
@injectable
class PickMockInterview {
  static const double selfExplainShare = 0.3;

  final ContentRepository _contentRepository;

  PickMockInterview(this._contentRepository);

  Future<List<String>> call(
    Iterable<String> candidateIds, {
    required int count,
    required bool includePremium,
    Random? random,
  }) async {
    final catalog = (await _contentRepository.loadCatalog()).value;
    if (catalog == null) return const [];
    final rng = random ?? Random();
    final candidates = [
      for (final id in candidateIds.toSet())
        if (catalog.questionById(id) case final question?
            when includePremium || !question.level.isPremium)
          question,
    ]..shuffle(rng);
    if (candidates.length <= count) return _ordered(candidates);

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
    return _ordered(picked);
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

  List<String> _ordered(List<Question> questions) => [
        for (final question in [...questions]
          ..sort((a, b) => a.level.index.compareTo(b.level.index)))
          question.id,
      ];
}
