// Project imports:
import 'package:interview_practice/features/reminder/domain/entities/reminder_message.dart';

/// Local notifications of the device.
abstract class NotificationScheduler {
  /// Asks the OS for permission; `true` when notifications may be shown.
  Future<bool> requestPermission();

  /// Replaces every scheduled reminder with [messages].
  Future<void> replaceAll(List<ReminderMessage> messages);
}
