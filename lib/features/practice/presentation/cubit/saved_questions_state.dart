part of 'saved_questions_cubit.dart';

@freezed
sealed class SavedQuestionsState with _$SavedQuestionsState {
  const factory SavedQuestionsState.loading() = SavedQuestionsLoading;

  const factory SavedQuestionsState.loaded(SavedQuestions saved) =
      SavedQuestionsLoaded;
}
