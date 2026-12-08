// Dart imports:
import 'dart:async';

// Flutter imports:
import 'package:flutter/foundation.dart';

// Package imports:
import 'package:injectable/injectable.dart';

// Project imports:
import 'package:interview_practice/features/practice/domain/repositories/practice_repository.dart';
import 'package:interview_practice/features/profile/domain/repositories/profile_repository.dart';
import 'package:interview_practice/features/reminder/domain/entities/reminder_settings.dart';
import 'package:interview_practice/features/reminder/domain/repositories/notification_scheduler.dart';
import 'package:interview_practice/features/reminder/domain/repositories/reminder_repository.dart';
import 'package:interview_practice/features/reminder/domain/usecase/plan_reminders.dart';

@injectable
class GetReminderSettings {
  final ReminderRepository _repository;

  GetReminderSettings(this._repository);

  ReminderSettings call() => _repository.settings;
}

/// Saves the settings; turning reminders on asks for the notification
/// permission first and returns `false` when it is denied.
@injectable
class SaveReminderSettings {
  final ReminderRepository _repository;
  final NotificationScheduler _scheduler;

  SaveReminderSettings(this._repository, this._scheduler);

  Future<bool> call(ReminderSettings settings) async {
    if (settings.enabled && !_repository.settings.enabled) {
      final granted = await _scheduler.requestPermission();
      if (!granted) return false;
    }
    await _repository.save(settings);
    return true;
  }
}

/// Asks the OS for notification permission (e.g. before enabling the
/// alert ahead of the interview). `true` when notifications may be shown.
@injectable
class RequestNotificationPermission {
  final NotificationScheduler _scheduler;

  RequestNotificationPermission(this._scheduler);

  Future<bool> call() => _scheduler.requestPermission();
}

/// Keeps the scheduled reminders up to date: at app start and whenever
/// practice, the profile (interview date) or the settings change.
@lazySingleton
class ReminderSync {
  static const Duration debounce = Duration(seconds: 1);

  final ReminderRepository _repository;
  final NotificationScheduler _scheduler;
  final PlanReminders _planReminders;
  final PracticeRepository _practiceRepository;
  final ProfileRepository _profileRepository;
  final List<StreamSubscription<void>> _subscriptions = [];
  Timer? _timer;

  ReminderSync(
    this._repository,
    this._scheduler,
    this._planReminders,
    this._practiceRepository,
    this._profileRepository,
  );

  void start() {
    if (_subscriptions.isNotEmpty) return;
    _subscriptions.addAll([
      for (final stream in [
        _repository.changes,
        _practiceRepository.changes,
        _profileRepository.changes,
      ])
        stream.listen((_) => _schedule()),
    ]);
    unawaited(reschedule());
  }

  void _schedule() {
    _timer?.cancel();
    _timer = Timer(debounce, () => unawaited(reschedule()));
  }

  Future<void> reschedule() async {
    try {
      final messages = await _planReminders(_repository.settings);
      await _scheduler.replaceAll(messages);
    } catch (error) {
      // Missing plugin (tests) or OS errors must never break the app.
      debugPrint('Scheduling reminders failed: $error');
    }
  }

  Future<void> dispose() async {
    _timer?.cancel();
    for (final subscription in _subscriptions) {
      await subscription.cancel();
    }
    _subscriptions.clear();
  }
}
