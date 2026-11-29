part of 'roadmap_picker_cubit.dart';

/// `position`: ready-made roadmaps by role; `language`: a custom roadmap
/// merging the picked languages / frameworks.
enum RoadmapPickerMode { position, language }

sealed class RoadmapPickerState extends Equatable {
  const RoadmapPickerState();

  @override
  List<Object?> get props => [];
}

final class RoadmapPickerLoading extends RoadmapPickerState {
  const RoadmapPickerLoading();
}

final class RoadmapPickerLoaded extends RoadmapPickerState {
  final List<TrackOverview> tracks;

  /// [tracks] after the category and search filters.
  final List<TrackOverview> visibleTracks;
  final Set<String> savedTrackIds;

  /// Ids of the roadmaps the learner already follows.
  final Set<String> roadmapIds;
  final String? category;
  final String query;

  /// Tracks of a custom roadmap, in pick order.
  final List<String> selectedTrackIds;

  /// Add-on modules (Firebase, AWS…) added to the new roadmap.
  final Set<String> selectedAddonIds;
  final QuestionLevel level;
  final bool saving;
  final bool done;
  final RoadmapPickerMode mode;
  final List<Position> positions;
  final String? positionId;
  final String? optionId;

  const RoadmapPickerLoaded({
    required this.tracks,
    required this.visibleTracks,
    required this.savedTrackIds,
    required this.roadmapIds,
    required this.level,
    this.category,
    this.query = '',
    this.selectedTrackIds = const [],
    this.selectedAddonIds = const {},
    this.saving = false,
    this.done = false,
    this.mode = RoadmapPickerMode.position,
    this.positions = const [],
    this.positionId,
    this.optionId,
  });

  /// First picked track (the icon of a custom roadmap).
  String? get selectedTrackId => selectedTrackIds.firstOrNull;

  /// Add-on modules that can be added (Firebase, Docker…).
  List<TrackOverview> get addons => [
        for (final overview in tracks)
          if (overview.track.isAddon && overview.track.isAvailable) overview,
      ];

  /// Add-ons suggested for the picked ready-made roadmap.
  Set<String> get suggestedAddonIds => switch (mode) {
        RoadmapPickerMode.position => (option?.addons ?? const []).toSet(),
        RoadmapPickerMode.language => const {},
      };

  Position? get position =>
      positions.where((p) => p.id == positionId).firstOrNull;

  PositionOption? get option => position?.optionById(optionId ?? '');

  /// Names of every track the picked position option includes.
  List<String> get positionTrackIds => switch ((position, option)) {
        (final position?, final option?) => position.trackIdsFor(option),
        _ => const [],
      };

  bool get canConfirm =>
      !saving &&
      !done &&
      switch (mode) {
        RoadmapPickerMode.language => selectedTrackIds.isNotEmpty,
        RoadmapPickerMode.position => option != null,
      };

  /// The picked roadmap is already one of the learner's roadmaps.
  bool get isExisting => switch (mode) {
        RoadmapPickerMode.language => selectedTrackIds.isNotEmpty &&
            roadmapIds.contains(
              selectedTrackIds.length == 1 && selectedAddonIds.isEmpty
                  ? UserRoadmap.idOf(selectedTrackIds.single, level)
                  : UserRoadmap.customIdOf(selectedTrackIds, level),
            ),
        RoadmapPickerMode.position => option != null &&
            roadmapIds.contains(
              UserRoadmap.positionIdOf(positionId!, optionId!, level),
            ),
      };

  RoadmapPickerLoaded copyWith({
    List<TrackOverview>? visibleTracks,
    String? Function()? category,
    String? query,
    List<String>? selectedTrackIds,
    Set<String>? selectedAddonIds,
    QuestionLevel? level,
    bool? saving,
    bool? done,
    RoadmapPickerMode? mode,
    String? positionId,
    String? optionId,
  }) {
    return RoadmapPickerLoaded(
      tracks: tracks,
      visibleTracks: visibleTracks ?? this.visibleTracks,
      savedTrackIds: savedTrackIds,
      roadmapIds: roadmapIds,
      category: category == null ? this.category : category(),
      query: query ?? this.query,
      selectedTrackIds: selectedTrackIds ?? this.selectedTrackIds,
      selectedAddonIds: selectedAddonIds ?? this.selectedAddonIds,
      level: level ?? this.level,
      saving: saving ?? this.saving,
      done: done ?? this.done,
      mode: mode ?? this.mode,
      positions: positions,
      positionId: positionId ?? this.positionId,
      optionId: optionId ?? this.optionId,
    );
  }

  @override
  List<Object?> get props => [
        tracks,
        visibleTracks,
        savedTrackIds,
        roadmapIds,
        category,
        query,
        selectedTrackIds,
        selectedAddonIds,
        level,
        saving,
        done,
        mode,
        positions,
        positionId,
        optionId,
      ];
}
