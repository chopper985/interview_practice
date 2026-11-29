// Dart imports:
import 'dart:convert';

// Flutter imports:
import 'package:flutter/foundation.dart';

// Package imports:
import 'package:hive_ce/hive.dart';
import 'package:injectable/injectable.dart';

// Project imports:
import 'package:interview_practice/core/constants/storage_key.dart';
import 'package:interview_practice/features/reminder/domain/entities/reminder_settings.dart';

abstract class ReminderLocalDataSource {
  ReminderSettings read();

  Future<void> write(ReminderSettings settings);
}

@LazySingleton(as: ReminderLocalDataSource)
class HiveReminderLocalDataSource implements ReminderLocalDataSource {
  static const String _key = 'settings';

  Box<String> get _box => Hive.box<String>(StorageKeys.reminderBox);

  @override
  ReminderSettings read() {
    final raw = _box.get(_key);
    if (raw == null) return const ReminderSettings();
    try {
      return ReminderSettings.fromJson(
        jsonDecode(raw) as Map<String, dynamic>,
      );
    } catch (error) {
      debugPrint('Unreadable reminder settings: $error');
      return const ReminderSettings();
    }
  }

  @override
  Future<void> write(ReminderSettings settings) =>
      _box.put(_key, jsonEncode(settings.toJson()));
}
