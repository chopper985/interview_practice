// Dart imports:
import 'dart:io';

// Package imports:
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_timezone/flutter_timezone.dart';
import 'package:injectable/injectable.dart';
import 'package:timezone/data/latest_all.dart' as tz_data;
import 'package:timezone/timezone.dart' as tz;

// Project imports:
import 'package:interview_practice/core/app/languages/data/localization.dart';
import 'package:interview_practice/features/reminder/domain/entities/enums/index.dart';
import 'package:interview_practice/features/reminder/domain/entities/reminder_message.dart';
import 'package:interview_practice/features/reminder/domain/repositories/notification_scheduler.dart';

/// flutter_local_notifications: one notification per planned day, inexact
/// (no exact-alarm permission), in the device time zone.
@LazySingleton(as: NotificationScheduler)
class LocalNotificationScheduler implements NotificationScheduler {
  static const int _firstId = 1000;
  static const String _channelId = 'practice_reminder';

  final FlutterLocalNotificationsPlugin _plugin =
      FlutterLocalNotificationsPlugin();
  Future<void>? _ready;

  Future<void> _init() => _ready ??= () async {
        tz_data.initializeTimeZones();
        final zone = await FlutterTimezone.getLocalTimezone();
        tz.setLocalLocation(tz.getLocation(zone.identifier));
        await _plugin.initialize(
          settings: const InitializationSettings(
            android: AndroidInitializationSettings('@mipmap/ic_launcher'),
            iOS: DarwinInitializationSettings(
              requestAlertPermission: false,
              requestBadgePermission: false,
              requestSoundPermission: false,
            ),
          ),
        );
      }();

  @override
  Future<bool> requestPermission() async {
    await _init();
    if (Platform.isAndroid) {
      return await _plugin
              .resolvePlatformSpecificImplementation<
                  AndroidFlutterLocalNotificationsPlugin>()
              ?.requestNotificationsPermission() ??
          false;
    }
    if (Platform.isIOS) {
      return await _plugin
              .resolvePlatformSpecificImplementation<
                  IOSFlutterLocalNotificationsPlugin>()
              ?.requestPermissions(alert: true, badge: true, sound: true) ??
          false;
    }
    return false;
  }

  @override
  Future<void> replaceAll(List<ReminderMessage> messages) async {
    await _init();
    await _plugin.cancelAll();
    final details = NotificationDetails(
      android: AndroidNotificationDetails(
        _channelId,
        Strings.reminderChannel.i18n,
        channelDescription: Strings.reminderChannelDescription.i18n,
      ),
      iOS: const DarwinNotificationDetails(),
    );
    for (final (index, message) in messages.indexed) {
      final (title, body) = _text(message);
      await _plugin.zonedSchedule(
        id: _firstId + index,
        scheduledDate: tz.TZDateTime.from(message.at, tz.local),
        notificationDetails: details,
        androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
        title: title,
        body: body,
      );
    }
  }

  (String, String) _text(ReminderMessage message) => switch (message.kind) {
        ReminderKind.interviewCountdown => message.count == 0
            ? (
                Strings.reminderInterviewTodayTitle.i18n,
                Strings.reminderInterviewTodayBody.i18n,
              )
            : (
                Strings.reminderCountdownTitle.i18n.fill([message.count]),
                Strings.reminderCountdownBody.i18n,
              ),
        ReminderKind.interviewSoon => (
            Strings.reminderInterviewSoonTitle.i18n.fill([message.count]),
            Strings.reminderInterviewSoonBody.i18n,
          ),
        ReminderKind.reviewDue => (
            Strings.reminderReviewTitle.i18n.fill([message.count]),
            Strings.reminderReviewBody.i18n,
          ),
        ReminderKind.streak => (
            Strings.reminderStreakTitle.i18n.fill([message.count]),
            Strings.reminderStreakBody.i18n,
          ),
        ReminderKind.generic => switch (message.count) {
            1 => (
                Strings.reminderGeneric2Title.i18n,
                Strings.reminderGeneric2Body.i18n,
              ),
            2 => (
                Strings.reminderGeneric3Title.i18n,
                Strings.reminderGeneric3Body.i18n,
              ),
            _ => (
                Strings.reminderGeneric1Title.i18n,
                Strings.reminderGeneric1Body.i18n,
              ),
          },
      };
}
