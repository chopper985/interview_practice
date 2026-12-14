part of 'onboarding_cubit.dart';

enum OnboardingStep { name, role, experience, stack }

class OnboardingState extends Equatable {
  final OnboardingStep step;
  final String name;
  final TargetRole? role;
  final ExperienceLevel? experience;

  /// Picked track ids, in pick order.
  final List<String> techStack;
  final DateTime? interviewDate;

  /// Every track, available or not, for the tech stack step.
  final List<TrackOverview> tracks;

  /// Search text of the tech stack step.
  final String stackQuery;

  /// Track ids suggested for each position (`positions.json` id): the
  /// position's main technologies, then its shared knowledge.
  final Map<String, List<String>> roleTrackIds;

  /// The tech stack step also lists technologies outside the suggestions.
  final bool showAllTracks;
  final bool saving;
  final bool done;

  const OnboardingState({
    this.step = OnboardingStep.name,
    this.name = '',
    this.role,
    this.experience,
    this.techStack = const [],
    this.interviewDate,
    this.tracks = const [],
    this.stackQuery = '',
    this.roleTrackIds = const {},
    this.showAllTracks = false,
    this.saving = false,
    this.done = false,
  });

  /// [tracks] whose name (Vietnamese or English) or id contains
  /// [stackQuery], case-insensitively and ignoring Vietnamese diacritics.
  List<TrackOverview> get visibleTracks {
    final needle = FilterTracks.normalize(stackQuery.trim());
    if (needle.isEmpty) return tracks;
    return [
      for (final overview in tracks)
        if (FilterTracks.normalize(
          [overview.track.id, ...overview.track.name.values.values].join(' '),
        ).contains(needle))
          overview,
    ];
  }

  bool get isSearchingStack => stackQuery.trim().isNotEmpty;

  /// Ids suggested for [role]; Fullstack gets Front-end and Back-end.
  List<String> get _suggestedIds {
    final current = role;
    if (current == null) return const [];
    final ids = current == TargetRole.fullstack
        ? [
            ...?roleTrackIds[TargetRole.frontend.positionId],
            ...?roleTrackIds[TargetRole.backend.positionId],
          ]
        : [...?roleTrackIds[current.positionId]];
    return ids.toSet().toList();
  }

  /// Technologies that fit the chosen role, in suggestion order.
  List<TrackOverview> get suggestedTracks {
    final byId = {for (final overview in tracks) overview.track.id: overview};
    return [
      for (final id in _suggestedIds)
        if (byId[id] case final overview?) overview,
    ];
  }

  /// Every other technology. When there are no suggestions (no role data),
  /// this is the whole list.
  List<TrackOverview> get otherTracks {
    final suggested = _suggestedIds.toSet();
    return [
      for (final overview in tracks)
        if (!suggested.contains(overview.track.id)) overview,
    ];
  }

  /// Picked technologies outside the suggestions, kept visible while the
  /// other technologies are collapsed.
  List<TrackOverview> get pickedOtherTracks => [
        for (final overview in otherTracks)
          if (techStack.contains(overview.track.id)) overview,
      ];

  int get stepNumber => step.index + 1;

  int get stepCount => OnboardingStep.values.length;

  bool get isLastStep => step == OnboardingStep.values.last;

  bool get canContinue => switch (step) {
        OnboardingStep.name => name.trim().isNotEmpty,
        OnboardingStep.role => role != null,
        OnboardingStep.experience => experience != null,
        OnboardingStep.stack => techStack.isNotEmpty && !saving,
      };

  OnboardingState copyWith({
    OnboardingStep? step,
    String? name,
    TargetRole? role,
    ExperienceLevel? experience,
    List<String>? techStack,
    DateTime? Function()? interviewDate,
    List<TrackOverview>? tracks,
    String? stackQuery,
    Map<String, List<String>>? roleTrackIds,
    bool? showAllTracks,
    bool? saving,
    bool? done,
  }) {
    return OnboardingState(
      step: step ?? this.step,
      name: name ?? this.name,
      role: role ?? this.role,
      experience: experience ?? this.experience,
      techStack: techStack ?? this.techStack,
      interviewDate:
          interviewDate == null ? this.interviewDate : interviewDate(),
      tracks: tracks ?? this.tracks,
      stackQuery: stackQuery ?? this.stackQuery,
      roleTrackIds: roleTrackIds ?? this.roleTrackIds,
      showAllTracks: showAllTracks ?? this.showAllTracks,
      saving: saving ?? this.saving,
      done: done ?? this.done,
    );
  }

  @override
  List<Object?> get props => [
        step,
        name,
        role,
        experience,
        techStack,
        interviewDate,
        tracks,
        stackQuery,
        roleTrackIds,
        showAllTracks,
        saving,
        done,
      ];
}
