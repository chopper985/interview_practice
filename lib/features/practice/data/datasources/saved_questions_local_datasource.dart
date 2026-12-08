// Dart imports:
import 'dart:convert';

// Flutter imports:
import 'package:flutter/foundation.dart';

// Package imports:
import 'package:hive_ce/hive.dart';
import 'package:injectable/injectable.dart';

// Project imports:
import 'package:interview_practice/core/constants/storage_key.dart';

abstract class SavedQuestionsLocalDataSource {
  List<String> read();

  Future<void> write(List<String> questionIds);
}

/// One JSON list of question ids, most recently saved first.
@LazySingleton(as: SavedQuestionsLocalDataSource)
class HiveSavedQuestionsLocalDataSource
    implements SavedQuestionsLocalDataSource {
  static const String _key = 'ids';

  Box<String> get _box => Hive.box<String>(StorageKeys.savedQuestionsBox);

  @override
  List<String> read() {
    final raw = _box.get(_key);
    if (raw == null) return const [];
    try {
      return List<String>.unmodifiable(jsonDecode(raw) as List);
    } catch (error) {
      debugPrint('Unreadable saved questions: $error');
      return const [];
    }
  }

  @override
  Future<void> write(List<String> questionIds) =>
      _box.put(_key, jsonEncode(questionIds));
}
