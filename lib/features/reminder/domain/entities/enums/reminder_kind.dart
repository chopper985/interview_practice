// Package imports:
import 'package:collection/collection.dart';
import 'package:json_annotation/json_annotation.dart';

/// What a daily reminder talks about, most useful first.
@JsonEnum()
enum ReminderKind {
  /// Days left before the interview date of the profile.
  @JsonValue('interview_countdown')
  interviewCountdown('interview_countdown'),

  /// Shortly before the interview (opt-in in the profile); count = hours.
  @JsonValue('interview_soon')
  interviewSoon('interview_soon'),

  /// Questions due for spaced-repetition review.
  @JsonValue('review_due')
  reviewDue('review_due'),

  /// Current streak to keep.
  @JsonValue('streak')
  streak('streak'),

  /// A generic nudge (variant chosen by the count).
  @JsonValue('generic')
  generic('generic');

  const ReminderKind(this.apiValue);

  final String apiValue;

  static ReminderKind fromApiValue(String? value) =>
      ReminderKind.values.firstWhereOrNull((item) => item.apiValue == value) ??
      ReminderKind.generic;
}
