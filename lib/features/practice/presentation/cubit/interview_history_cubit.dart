// Package imports:
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';

// Project imports:
import 'package:interview_practice/features/practice/domain/entities/interview_history.dart';
import 'package:interview_practice/features/practice/domain/usecase/get_interview_history.dart';

part 'interview_history_cubit.freezed.dart';
part 'interview_history_state.dart';

/// Interview progress screen: past interviews and the next step.
@injectable
class InterviewHistoryCubit extends Cubit<InterviewHistoryState> {
  final GetInterviewHistory _getHistory;

  InterviewHistoryCubit(this._getHistory)
      : super(const InterviewHistoryState.loading());

  Future<void> load() async {
    final history = await _getHistory();
    if (isClosed) return;
    emit(InterviewHistoryState.loaded(history));
  }
}
