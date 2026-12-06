// Package imports:
import 'package:injectable/injectable.dart';

// Project imports:
import 'package:interview_practice/features/content/domain/entities/content_catalog.dart';
import 'package:interview_practice/features/content/domain/entities/question.dart';
import 'package:interview_practice/features/content/domain/repositories/content_repository.dart';
import 'package:interview_practice/features/practice/domain/entities/interview_history.dart';
import 'package:interview_practice/features/practice/domain/repositories/practice_repository.dart';
import 'package:interview_practice/features/practice/domain/usecase/evaluate_interview.dart';

/// Every submitted interview with its verdict, and what to do next based on
/// the latest full interviews.
@injectable
class GetInterviewHistory {
  final ContentRepository _contentRepository;
  final PracticeRepository _practiceRepository;

  GetInterviewHistory(this._contentRepository, this._practiceRepository);

  Future<InterviewHistory> call() async {
    final catalog = (await _contentRepository.loadCatalog()).value;
    if (catalog == null) return const InterviewHistory();
    final sets = {for (final set in catalog.sets) set.id: set};
    const evaluate = EvaluateInterview();

    final attempts = <InterviewAttempt>[];
    // Oldest first from the repository; shown newest first.
    for (final result in (await _practiceRepository.getResults()).reversed) {
      if (!ContentCatalog.isInterviewSet(result.setId)) continue;
      final set = sets[result.setId];
      if (set == null) continue;
      final verdict = evaluate(
        result,
        questionOf: catalog.questionById,
        trackOf: catalog.trackById,
      );
      if (verdict == null) continue;
      attempts.add(
        InterviewAttempt(
          sessionId: result.sessionId,
          trackId: result.trackId,
          title: set.title,
          submittedAt: result.submittedAt,
          verdict: verdict,
          isFull: ContentCatalog.isFullInterviewSet(result.setId),
        ),
      );
    }
    return InterviewHistory(
      attempts: attempts,
      suggestion: _suggest(attempts.where((a) => a.isFull).toList()),
    );
  }

  /// [full] newest first.
  InterviewSuggestion? _suggest(List<InterviewAttempt> full) {
    if (full.isEmpty) return null;
    final latest = full.first.verdict;
    if (!latest.passed) {
      return InterviewSuggestion.review(
        level: latest.level,
        topics: latest.weakTopics,
      );
    }
    var streak = 0;
    for (final attempt in full) {
      final verdict = attempt.verdict;
      if (!verdict.passed || verdict.level != latest.level) break;
      streak++;
    }
    final nextIndex = latest.level.index + 1;
    if (streak >= InterviewSuggestion.levelUpStreak &&
        nextIndex < QuestionLevel.values.length) {
      return InterviewSuggestion.levelUp(
        level: latest.level,
        next: QuestionLevel.values[nextIndex],
      );
    }
    return InterviewSuggestion.keepGoing(level: latest.level, streak: streak);
  }
}
