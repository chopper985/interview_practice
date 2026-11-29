// Package imports:
import 'package:freezed_annotation/freezed_annotation.dart';

// Project imports:
import 'package:interview_practice/features/reminder/domain/entities/enums/index.dart';

part 'reminder_message.freezed.dart';

/// One scheduled reminder; the text is built from [kind] and [count]
/// (days left, questions due, streak days or the generic variant).
@freezed
abstract class ReminderMessage with _$ReminderMessage {
  const factory ReminderMessage({
    required DateTime at,
    required ReminderKind kind,
    @Default(0) int count,
  }) = _ReminderMessage;
}
