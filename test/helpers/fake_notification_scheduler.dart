// Project imports:
import 'package:interview_practice/features/reminder/domain/entities/reminder_message.dart';
import 'package:interview_practice/features/reminder/domain/repositories/notification_scheduler.dart';

/// Grants permission (unless [granted] is false) and records nothing.
class FakeNotificationScheduler implements NotificationScheduler {
  bool granted;

  FakeNotificationScheduler({this.granted = true});

  @override
  Future<bool> requestPermission() async => granted;

  @override
  Future<void> replaceAll(List<ReminderMessage> messages) async {}
}
