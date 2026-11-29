// Package imports:
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

// Project imports:
import 'package:interview_practice/features/catalog/domain/entities/track_overview.dart';
import 'package:interview_practice/features/catalog/domain/entities/user_roadmap.dart';
import 'package:interview_practice/features/catalog/domain/usecase/filter_tracks.dart';
import 'package:interview_practice/features/catalog/domain/usecase/get_explore_data.dart';
import 'package:interview_practice/features/catalog/domain/usecase/saved_tracks.dart';
import 'package:interview_practice/features/catalog/domain/usecase/user_roadmaps.dart';
import 'package:interview_practice/features/content/domain/entities/position.dart';
import 'package:interview_practice/features/content/domain/entities/question.dart';
import 'package:interview_practice/features/profile/domain/usecase/profile_usecases.dart';

part 'roadmap_picker_state.dart';

/// Adds a roadmap: a ready-made one (position + stack) or a custom one
/// merging several languages / frameworks, with optional add-on modules and
/// a level. Prefills from the profile; nothing is saved until [confirm].
@injectable
class RoadmapPickerCubit extends Cubit<RoadmapPickerState> {
  final GetTracks _getTracks;
  final GetSavedTrackIds _getSavedTrackIds;
  final GetUserRoadmaps _getUserRoadmaps;
  final SuggestRoadmapLevel _suggestLevel;
  final GetProfile _getProfile;
  final GetPositions _getPositions;
  final AddPositionRoadmap _addPositionRoadmap;
  final AddCustomRoadmap _addCustomRoadmap;
  final FilterTracks _filterTracks = const FilterTracks();

  RoadmapPickerCubit(
    this._getTracks,
    this._getSavedTrackIds,
    this._getUserRoadmaps,
    this._suggestLevel,
    this._getProfile,
    this._getPositions,
    this._addPositionRoadmap,
    this._addCustomRoadmap,
  ) : super(const RoadmapPickerLoading());

  /// [trackId] preselects a track for a custom roadmap, e.g. from Explore.
  Future<void> load({String? trackId}) async {
    final all = (await _getTracks()).value ?? const <TrackOverview>[];
    // Add-on modules are added to a roadmap, not picked as its language.
    final tracks = [
      for (final overview in all)
        if (!overview.track.isAddon) overview,
    ];
    final addonTracks = [
      for (final overview in all)
        if (overview.track.isAddon) overview,
    ];
    final positions = (await _getPositions()).value ?? const <Position>[];
    if (isClosed) return;
    final suggestedPosition = _suggestPosition(positions);
    final available = {
      for (final overview in tracks)
        if (overview.track.isAvailable) overview.track.id,
    };
    final suggested = [
      if (trackId != null) trackId,
      ...?_getProfile()?.techStack,
    ].where(available.contains).firstOrNull;

    emit(
      RoadmapPickerLoaded(
        tracks: [...tracks, ...addonTracks],
        visibleTracks: tracks,
        savedTrackIds: _getSavedTrackIds().toSet(),
        roadmapIds: {for (final r in _getUserRoadmaps().roadmaps) r.id},
        selectedTrackIds: [if (suggested != null) suggested],
        mode: trackId != null
            ? RoadmapPickerMode.language
            : RoadmapPickerMode.position,
        level: _suggestLevel(),
        positions: positions,
        positionId: suggestedPosition?.id,
        optionId: _suggestOption(suggestedPosition)?.id,
      ),
    );
  }

  /// Position matching the profile's target role.
  Position? _suggestPosition(List<Position> positions) {
    final positionId = _getProfile()?.role.positionId;
    return positions.where((p) => p.id == positionId).firstOrNull ??
        positions.firstOrNull;
  }

  /// First option including a track of the profile's stack, else the first.
  PositionOption? _suggestOption(Position? position) {
    if (position == null) return null;
    final stack = _getProfile()?.techStack ?? const <String>[];
    return position.options
            .where((option) => option.trackIds.any(stack.contains))
            .firstOrNull ??
        position.options.firstOrNull;
  }

  void selectMode(RoadmapPickerMode mode) =>
      _update((s) => s.copyWith(mode: mode));

  void selectPosition(String positionId) => _update((s) {
        final position =
            s.positions.where((p) => p.id == positionId).firstOrNull;
        if (position == null) return s;
        return s.copyWith(
          positionId: positionId,
          optionId: _suggestOption(position)?.id,
        );
      });

  void selectOption(String optionId) =>
      _update((s) => s.copyWith(optionId: optionId));

  void search(String query) => _update(
        (s) => s.copyWith(
          query: query,
          visibleTracks: _mainTracks(
            _filterTracks(s.tracks, s.category, query: query),
          ),
        ),
      );

  void selectCategory(String? category) => _update(
        (s) => s.copyWith(
          category: () => category,
          visibleTracks: _mainTracks(
            _filterTracks(s.tracks, category, query: s.query),
          ),
        ),
      );

  List<TrackOverview> _mainTracks(List<TrackOverview> tracks) => [
        for (final overview in tracks)
          if (!overview.track.isAddon) overview,
      ];

  /// Adds or removes a track of the custom roadmap; unavailable tracks and
  /// add-ons cannot be picked here.
  void selectTrack(String trackId) => _update((s) {
        final available = s.tracks.any(
          (overview) =>
              overview.track.id == trackId &&
              overview.track.isAvailable &&
              !overview.track.isAddon,
        );
        if (!available) return s;
        final ids = [...s.selectedTrackIds];
        if (!ids.remove(trackId)) ids.add(trackId);
        return s.copyWith(selectedTrackIds: ids);
      });

  /// Adds or removes an add-on module of the new roadmap.
  void toggleAddon(String addonId) => _update((s) {
        final ids = {...s.selectedAddonIds};
        if (!ids.remove(addonId)) ids.add(addonId);
        return s.copyWith(selectedAddonIds: ids);
      });

  void selectLevel(QuestionLevel level) =>
      _update((s) => s.copyWith(level: level));

  /// Adds (or reopens) the roadmap and makes it the active one.
  Future<void> confirm() async {
    final current = state;
    if (current is! RoadmapPickerLoaded || !current.canConfirm) return;
    emit(current.copyWith(saving: true));
    switch (current.mode) {
      case RoadmapPickerMode.language:
        await _addCustomRoadmap(
          current.selectedTrackIds,
          current.level,
          addonIds: current.selectedAddonIds.toList(),
        );
      case RoadmapPickerMode.position:
        await _addPositionRoadmap(
          current.positionId!,
          current.optionId!,
          current.level,
          addonIds: current.selectedAddonIds.toList(),
        );
    }
    final latest = state;
    if (!isClosed && latest is RoadmapPickerLoaded) {
      emit(latest.copyWith(saving: false, done: true));
    }
  }

  void _update(RoadmapPickerLoaded Function(RoadmapPickerLoaded s) change) {
    final current = state;
    if (current is RoadmapPickerLoaded && !current.saving) {
      emit(change(current));
    }
  }
}
