// Package imports:
import 'package:injectable/injectable.dart';

// Project imports:
import 'package:interview_practice/core/helpers/app_clock.dart';
import 'package:interview_practice/features/content/domain/entities/content_catalog.dart';
import 'package:interview_practice/features/content/domain/repositories/content_repository.dart';
import 'package:interview_practice/features/practice/domain/entities/review_queue.dart';
import 'package:interview_practice/features/practice/domain/entities/session_result.dart';
import 'package:interview_practice/features/practice/domain/repositories/practice_repository.dart';

/// Spaced repetition built from the practice history (nothing extra is
/// stored, so it follows the learner across devices):
/// - a question enters review when it is answered wrong (or skipped);
/// - each correct answer since the last mistake moves it to a longer
///   interval ([intervalsInDays]); a new mistake starts over;
/// - after [intervalsInDays.length] correct answers in a row it is learned.
@injectable
class GetReviewQueue {
  static const List<int> intervalsInDays = [1, 3, 7, 14, 30];

  /// Questions per review session.
  static const int sessionSize = ContentCatalog.shortPracticeQuestions;

  final ContentRepository _contentRepository;
  final PracticeRepository _practiceRepository;
  final AppClock _clock;

  GetReviewQueue(this._contentRepository, this._practiceRepository, this._clock);

  Future<ReviewQueue> call() async {
    final catalog = (await _contentRepository.loadCatalog()).value;
    if (catalog == null) return const ReviewQueue();
    final results = await _practiceRepository.getResults();

    // Answers per question, oldest first (results are sorted by date).
    final history = <String, List<(DateTime, bool)>>{};
    for (final result in results) {
      for (final item in result.items) {
        if (!item.status.isGraded) continue;
        history
            .putIfAbsent(item.questionId, () => [])
            .add((result.submittedAt, item.status == AnswerStatus.correct));
      }
    }

    final now = _clock.now();
    final today = DateTime(now.year, now.month, now.day);
    final dueByTrack = <String, List<(DateTime, String)>>{};
    var upcoming = 0;
    for (final MapEntry(key: questionId, value: answers) in history.entries) {
      final lastMistake = answers.lastIndexWhere((answer) => !answer.$2);
      if (lastMistake < 0) continue;
      final streak = answers.length - 1 - lastMistake;
      if (streak >= intervalsInDays.length) continue;
      final question = catalog.questionById(questionId);
      if (question == null) continue;
      final last = answers.last.$1;
      final dueDate = DateTime(last.year, last.month, last.day)
          .add(Duration(days: intervalsInDays[streak]));
      if (dueDate.isAfter(today)) {
        upcoming++;
      } else {
        dueByTrack
            .putIfAbsent(question.trackId, () => [])
            .add((dueDate, questionId));
      }
    }

    final groups = <ReviewGroup>[
      for (final MapEntry(key: trackId, value: items) in dueByTrack.entries)
        if (catalog.trackById(trackId) case final track?)
          ReviewGroup(
            track: track,
            questionIds: [
              for (final item in items..sort((a, b) => a.$1.compareTo(b.$1)))
                item.$2,
            ],
          ),
    ]..sort((a, b) => b.questionIds.length.compareTo(a.questionIds.length));
    return ReviewQueue(due: groups, upcoming: upcoming);
  }
}
