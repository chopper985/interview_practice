// Dart imports:
import 'dart:math' as math;

// Project imports:
import 'package:interview_practice/features/content/domain/entities/localized_text.dart';
import 'package:interview_practice/features/content/domain/entities/question.dart';
import 'package:interview_practice/features/content/domain/entities/track.dart';
import 'package:interview_practice/features/practice/domain/entities/interview_history.dart';
import 'package:interview_practice/features/practice/domain/entities/session_result.dart';

/// Grades an interview as a whole: the level is the one most questions were
/// asked at, passing needs [passRatio] of the graded answers, and topics
/// under [weakRatio] are listed to review.
class EvaluateInterview {
  static const double passRatio = 0.7;
  static const double weakRatio = 0.5;
  static const int maxWeakTopics = 3;

  const EvaluateInterview();

  /// `null` when nothing was graded (only open questions, all self-checked).
  InterviewVerdict? call(
    SessionResult result, {
    required Question? Function(String questionId) questionOf,
    required Track? Function(String trackId) trackOf,
  }) {
    final graded = result.gradedCount;
    if (graded == 0) return null;

    final levels = <QuestionLevel, int>{};
    final correct = <String, int>{};
    final total = <String, int>{};
    final names = <String, LocalizedText>{};
    for (final item in result.items) {
      final question = questionOf(item.questionId);
      if (question == null) continue;
      levels[question.level] = (levels[question.level] ?? 0) + 1;
      if (!item.status.isGraded) continue;
      final key = '${question.trackId}.${question.topicId}';
      final topic = trackOf(question.trackId)?.topicById(question.topicId);
      names[key] = topic?.name ?? LocalizedText({LocalizedText.defaultLanguage: question.topicId});
      total[key] = (total[key] ?? 0) + 1;
      if (item.status == AnswerStatus.correct) {
        correct[key] = (correct[key] ?? 0) + 1;
      }
    }
    if (levels.isEmpty) return null;

    final level =
        levels.entries.reduce((a, b) => b.value > a.value ? b : a).key;
    double ratio(String key) => (correct[key] ?? 0) / total[key]!;
    final weak = total.keys.where((key) => ratio(key) < weakRatio).toList()
      ..sort((a, b) => ratio(a).compareTo(ratio(b)));
    return InterviewVerdict(
      level: level,
      correct: result.correctCount,
      graded: graded,
      needed: math.min(graded, (graded * passRatio).ceil()),
      weakTopics: [for (final key in weak.take(maxWeakTopics)) names[key]!],
    );
  }
}
