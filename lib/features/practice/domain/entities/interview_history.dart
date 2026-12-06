// Package imports:
import 'package:freezed_annotation/freezed_annotation.dart';

// Project imports:
import 'package:interview_practice/features/content/domain/entities/localized_text.dart';
import 'package:interview_practice/features/content/domain/entities/question.dart';

part 'interview_history.freezed.dart';

/// Pass or not of one interview at the level most questions were asked at.
@freezed
abstract class InterviewVerdict with _$InterviewVerdict {
  const InterviewVerdict._();

  const factory InterviewVerdict({
    required QuestionLevel level,
    required int correct,
    required int graded,

    /// Correct answers needed to pass.
    required int needed,

    /// Weakest topics first, at most a few.
    @Default(<LocalizedText>[]) List<LocalizedText> weakTopics,
  }) = _InterviewVerdict;

  bool get passed => correct >= needed;

  double get ratio => graded == 0 ? 0 : correct / graded;
}

/// One submitted interview (mock or full).
@freezed
abstract class InterviewAttempt with _$InterviewAttempt {
  const factory InterviewAttempt({
    required String sessionId,
    required String trackId,
    required LocalizedText title,
    required DateTime submittedAt,
    required InterviewVerdict verdict,

    /// Full 30-question interview rather than the short mock.
    required bool isFull,
  }) = _InterviewAttempt;
}

/// What to do after the latest full interviews.
@freezed
sealed class InterviewSuggestion with _$InterviewSuggestion {
  /// Passed [InterviewSuggestion.levelUpStreak] in a row: try [next].
  const factory InterviewSuggestion.levelUp({
    required QuestionLevel level,
    required QuestionLevel next,
  }) = InterviewLevelUp;

  /// Passing at [level]: [streak] of the passes needed to level up.
  const factory InterviewSuggestion.keepGoing({
    required QuestionLevel level,
    required int streak,
  }) = InterviewKeepGoing;

  /// Last one not passed: review [topics] (may be empty) and retry.
  const factory InterviewSuggestion.review({
    required QuestionLevel level,
    @Default(<LocalizedText>[]) List<LocalizedText> topics,
  }) = InterviewReview;

  /// Full interviews passed in a row at one level to suggest the next.
  static const int levelUpStreak = 3;
}

@freezed
abstract class InterviewHistory with _$InterviewHistory {
  const factory InterviewHistory({
    /// Newest first.
    @Default(<InterviewAttempt>[]) List<InterviewAttempt> attempts,
    InterviewSuggestion? suggestion,
  }) = _InterviewHistory;
}
