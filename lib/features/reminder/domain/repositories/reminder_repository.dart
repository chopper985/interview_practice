// Project imports:
import 'package:hirebound/features/reminder/domain/entities/reminder_settings.dart';

abstract class ReminderRepository {
  ReminderSettings get settings;

  Future<void> save(ReminderSettings settings);

  /// Fires after [save].
  Stream<void> get changes;
}
