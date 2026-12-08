// Dart imports:
import 'dart:async';

// Package imports:
import 'package:injectable/injectable.dart';

// Project imports:
import 'package:interview_practice/features/practice/data/datasources/saved_questions_local_datasource.dart';
import 'package:interview_practice/features/practice/domain/repositories/saved_questions_repository.dart';

@LazySingleton(as: SavedQuestionsRepository)
class SavedQuestionsRepositoryImpl extends SavedQuestionsRepository {
  final SavedQuestionsLocalDataSource _local;
  final StreamController<void> _changes = StreamController<void>.broadcast();

  SavedQuestionsRepositoryImpl(this._local);

  @override
  List<String> get savedQuestionIds => _local.read();

  @override
  Stream<void> get changes => _changes.stream;

  @override
  Future<void> replaceAll(List<String> questionIds) async {
    await _local.write(questionIds.toSet().toList());
    _changes.add(null);
  }

  @override
  Future<bool> toggle(String questionId) async {
    final ids = [..._local.read()];
    final removed = ids.remove(questionId);
    if (!removed) ids.insert(0, questionId);
    await _local.write(ids);
    _changes.add(null);
    return !removed;
  }
}
