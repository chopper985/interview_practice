// Dart imports:
import 'dart:async';

// Package imports:
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

// Project imports:
import 'package:interview_practice/features/catalog/domain/entities/explore_dashboard.dart';
import 'package:interview_practice/features/catalog/domain/usecase/get_explore_data.dart';
import 'package:interview_practice/features/content/domain/entities/content_failure.dart';
import 'package:interview_practice/features/content/domain/entities/content_issue.dart';
import 'package:interview_practice/features/practice/domain/entities/practice_hub.dart';
import 'package:interview_practice/features/practice/domain/entities/review_queue.dart';
import 'package:interview_practice/features/practice/domain/entities/saved_questions.dart';
import 'package:interview_practice/features/practice/domain/usecase/get_practice_hub.dart';
import 'package:interview_practice/features/practice/domain/usecase/get_review_queue.dart';
import 'package:interview_practice/features/practice/domain/usecase/saved_question_usecases.dart';

part 'practice_hub_state.dart';

@injectable
class PracticeHubCubit extends Cubit<PracticeHubState> {
  final GetPracticeHub _getHub;
  final GetExploreDashboard _getDashboard;
  final GetReviewQueue _getReviewQueue;
  final GetSavedQuestions _getSavedQuestions;
  late final StreamSubscription<void> _progressSubscription;
  late final StreamSubscription<void> _savedSubscription;

  PracticeHubCubit(
    this._getHub,
    this._getDashboard,
    this._getReviewQueue,
    this._getSavedQuestions,
    WatchProgress watch,
    WatchSavedQuestions watchSaved,
  ) : super(const PracticeHubLoading()) {
    _progressSubscription = watch().listen((_) => refresh());
    _savedSubscription = watchSaved().listen((_) => refresh());
  }

  Future<void> load() async {
    emit(const PracticeHubLoading());
    await _emitLoaded();
  }

  /// Reloads after practice without showing the loading state.
  Future<void> refresh() async {
    if (state is PracticeHubLoaded) await _emitLoaded();
  }

  Future<void> _emitLoaded() async {
    final result = await _getHub();
    final hub = result.value;
    if (hub == null) {
      final error = result.error;
      if (!isClosed) {
        emit(
          PracticeHubInvalidContent(
            error is ContentFailure ? error.issues : const [],
          ),
        );
      }
      return;
    }
    final dashboard = await _getDashboard();
    final review = await _getReviewQueue();
    final saved = await _getSavedQuestions();
    if (!isClosed) {
      emit(
        PracticeHubLoaded(
          hub: hub,
          learner: dashboard.learner,
          review: review,
          saved: saved,
        ),
      );
    }
  }

  @override
  Future<void> close() async {
    await _progressSubscription.cancel();
    await _savedSubscription.cancel();
    return super.close();
  }
}
