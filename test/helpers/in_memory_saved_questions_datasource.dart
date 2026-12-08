// Project imports:
import 'package:interview_practice/features/practice/data/datasources/saved_questions_local_datasource.dart';

class InMemorySavedQuestionsLocalDataSource
    implements SavedQuestionsLocalDataSource {
  List<String> ids = const [];

  @override
  List<String> read() => ids;

  @override
  Future<void> write(List<String> questionIds) async =>
      ids = List.of(questionIds);
}
