/// Questions the learner saved to practise again later ("save for review"
/// while answering).
abstract class SavedQuestionsRepository {
  /// Saved question ids, most recently saved first.
  List<String> get savedQuestionIds;

  bool isSaved(String questionId) => savedQuestionIds.contains(questionId);

  /// Saves the question, or removes it when already saved. Returns whether
  /// it is saved afterwards.
  Future<bool> toggle(String questionId);

  /// Replaces the whole list (cloud sync, sign-out).
  Future<void> replaceAll(List<String> questionIds);

  /// Fires after the saved list changes.
  Stream<void> get changes;
}
