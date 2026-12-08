part of 'practice_hub_cubit.dart';

sealed class PracticeHubState extends Equatable {
  const PracticeHubState();

  @override
  List<Object?> get props => [];
}

final class PracticeHubLoading extends PracticeHubState {
  const PracticeHubLoading();
}

final class PracticeHubInvalidContent extends PracticeHubState {
  final List<ContentIssue> issues;

  const PracticeHubInvalidContent(this.issues);

  @override
  List<Object?> get props => [issues];
}

final class PracticeHubLoaded extends PracticeHubState {
  final PracticeHub hub;

  /// Header data (role label, streak).
  final LearnerSummary learner;

  /// Spaced-repetition reviews due today.
  final ReviewQueue review;

  /// Questions saved for later practice, by track.
  final SavedQuestions saved;

  const PracticeHubLoaded({
    required this.hub,
    required this.learner,
    this.review = const ReviewQueue(),
    this.saved = const SavedQuestions(),
  });

  @override
  List<Object?> get props => [hub, learner, review, saved];
}
