// Project imports:
import 'package:interview_practice/features/reminder/domain/entities/reminder_settings.dart';

abstract class ReminderRepository {
  ReminderSettings get settings;

  Future<void> save(ReminderSettings settings);

  /// Fires after [save].
  Stream<void> get changes;
}
