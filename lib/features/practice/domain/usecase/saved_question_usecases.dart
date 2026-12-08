// Package imports:
import 'package:injectable/injectable.dart';

// Project imports:
import 'package:interview_practice/features/content/domain/entities/question.dart';
import 'package:interview_practice/features/content/domain/repositories/content_repository.dart';
import 'package:interview_practice/features/practice/domain/entities/saved_questions.dart';
import 'package:interview_practice/features/practice/domain/repositories/saved_questions_repository.dart';

/// Saves or unsaves a question for later practice.
@injectable
class ToggleSavedQuestion {
  final SavedQuestionsRepository _repository;

  ToggleSavedQuestion(this._repository);

  /// Ids saved now.
  Set<String> get savedIds => _repository.savedQuestionIds.toSet();

  /// Returns whether [questionId] is saved afterwards.
  Future<bool> call(String questionId) => _repository.toggle(questionId);
}

/// Fires when a question is saved or removed.
@injectable
class WatchSavedQuestions {
  final SavedQuestionsRepository _repository;

  WatchSavedQuestions(this._repository);

  Stream<void> call() => _repository.changes;
}

/// Saved questions grouped by track; ids no longer in the content are
/// skipped.
@injectable
class GetSavedQuestions {
  final ContentRepository _contentRepository;
  final SavedQuestionsRepository _repository;

  GetSavedQuestions(this._contentRepository, this._repository);

  Future<SavedQuestions> call() async {
    final catalog = (await _contentRepository.loadCatalog()).value;
    if (catalog == null) return const SavedQuestions();
    // Insertion order keeps the most recently saved track first.
    final byTrack = <String, List<Question>>{};
    for (final id in _repository.savedQuestionIds) {
      final question = catalog.questionById(id);
      if (question == null) continue;
      byTrack.putIfAbsent(question.trackId, () => []).add(question);
    }
    return SavedQuestions(
      groups: [
        for (final MapEntry(key: trackId, value: questions)
            in byTrack.entries)
          if (catalog.trackById(trackId) case final track?)
            SavedQuestionGroup(track: track, questions: questions),
      ],
    );
  }
}
