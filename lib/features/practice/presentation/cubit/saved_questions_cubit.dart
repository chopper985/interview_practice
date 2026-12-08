// Dart imports:
import 'dart:async';

// Package imports:
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';

// Project imports:
import 'package:interview_practice/features/practice/domain/entities/saved_questions.dart';
import 'package:interview_practice/features/practice/domain/usecase/saved_question_usecases.dart';

part 'saved_questions_cubit.freezed.dart';
part 'saved_questions_state.dart';

/// "Saved questions" screen: every saved question by track, to practise
/// them or remove them from the list.
@injectable
class SavedQuestionsCubit extends Cubit<SavedQuestionsState> {
  final GetSavedQuestions _getSavedQuestions;
  final ToggleSavedQuestion _toggleSaved;
  late final StreamSubscription<void> _subscription;

  SavedQuestionsCubit(
    this._getSavedQuestions,
    this._toggleSaved,
    WatchSavedQuestions watch,
  ) : super(const SavedQuestionsState.loading()) {
    _subscription = watch().listen((_) => load());
  }

  Future<void> load() async {
    final saved = await _getSavedQuestions();
    if (!isClosed) emit(SavedQuestionsState.loaded(saved));
  }

  /// Removes [questionId] from the saved list (the list reloads itself).
  Future<void> remove(String questionId) => _toggleSaved(questionId);

  @override
  Future<void> close() async {
    await _subscription.cancel();
    return super.close();
  }
}
