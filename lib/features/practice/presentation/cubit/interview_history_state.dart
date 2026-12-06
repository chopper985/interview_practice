part of 'interview_history_cubit.dart';

@freezed
sealed class InterviewHistoryState with _$InterviewHistoryState {
  const factory InterviewHistoryState.loading() = InterviewHistoryLoading;

  const factory InterviewHistoryState.loaded(InterviewHistory history) =
      InterviewHistoryLoaded;
}
