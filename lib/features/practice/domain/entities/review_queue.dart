// Package imports:
import 'package:freezed_annotation/freezed_annotation.dart';

// Project imports:
import 'package:interview_practice/features/content/domain/entities/track.dart';

part 'review_queue.freezed.dart';

/// Questions of one track due for review today (spaced repetition).
@freezed
abstract class ReviewGroup with _$ReviewGroup {
  const factory ReviewGroup({
    required Track track,

    /// Due questions, most overdue first.
    required List<String> questionIds,
  }) = _ReviewGroup;
}

/// Everything due today plus what is scheduled later, for the Practice tab
/// and the daily reminder.
@freezed
abstract class ReviewQueue with _$ReviewQueue {
  const ReviewQueue._();

  const factory ReviewQueue({
    @Default(<ReviewGroup>[]) List<ReviewGroup> due,

    /// Questions still being learned but not due yet.
    @Default(0) int upcoming,
  }) = _ReviewQueue;

  int get dueCount =>
      due.fold(0, (sum, group) => sum + group.questionIds.length);
}
