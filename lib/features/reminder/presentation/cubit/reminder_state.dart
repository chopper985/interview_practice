part of 'reminder_cubit.dart';

@freezed
abstract class ReminderState with _$ReminderState {
  const factory ReminderState({
    @Default(ReminderSettings()) ReminderSettings settings,

    /// Turning reminders on was refused by the OS permission prompt.
    @Default(false) bool permissionDenied,
    @Default(false) bool saving,
  }) = _ReminderState;
}
