// Dart imports:
import 'dart:async';

// Package imports:
import 'package:injectable/injectable.dart';

// Project imports:
import 'package:interview_practice/features/reminder/data/datasources/reminder_local_datasource.dart';
import 'package:interview_practice/features/reminder/domain/entities/reminder_settings.dart';
import 'package:interview_practice/features/reminder/domain/repositories/reminder_repository.dart';

@LazySingleton(as: ReminderRepository)
class ReminderRepositoryImpl implements ReminderRepository {
  final ReminderLocalDataSource _local;
  final StreamController<void> _changes = StreamController<void>.broadcast();

  ReminderRepositoryImpl(this._local);

  @override
  ReminderSettings get settings => _local.read();

  @override
  Stream<void> get changes => _changes.stream;

  @override
  Future<void> save(ReminderSettings settings) async {
    await _local.write(settings);
    _changes.add(null);
  }
}
