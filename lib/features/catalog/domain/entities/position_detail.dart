// Package imports:
import 'package:equatable/equatable.dart';

// Project imports:
import 'package:hirebound/features/catalog/domain/entities/explore_dashboard.dart';
import 'package:hirebound/features/catalog/domain/entities/roadmap_stage.dart';
import 'package:hirebound/features/content/domain/entities/position.dart';
import 'package:hirebound/features/content/domain/entities/question.dart';
import 'package:hirebound/features/content/domain/entities/track.dart';

/// Progress of one track inside a position roadmap, up to its level.
class PositionTrackProgress extends Equatable {
  final Track track;

  /// Part of the chosen option (vs shared core knowledge).
  final bool isMain;

  /// An add-on module added to the roadmap (Firebase, AWS…).
  final bool isAddon;

  /// Topics of the track kept for this roadmap; `null` keeps them all.
  final List<String>? topicIds;
  final int total;
  final int answered;

  const PositionTrackProgress({
    required this.track,
    required this.isMain,
    required this.total,
    required this.answered,
    this.isAddon = false,
    this.topicIds,
  });

  double get ratio => total == 0 ? 0 : answered / total;

  @override
  List<Object?> get props =>
      [track, isMain, isAddon, topicIds, total, answered];
}

/// A position roadmap: tracks with progress and the mixed mock test pool.
class PositionDetail extends Equatable {
  final Position position;
  final PositionOption option;
  final QuestionLevel level;
  final List<PositionTrackProgress> tracks;

  /// Generated set with every question of the tracks up to [level].
  final String mockSetId;
  final List<String> mockQuestionIds;
  final bool mockIsPremium;
  final LearnerSummary learner;

  /// Id of the roadmap shown, to change its add-ons.
  final String roadmapId;

  /// Every add-on module, suggested ones for this stack first.
  final List<Track> availableAddons;

  /// Add-ons suggested for this stack (subset of [availableAddons]).
  final Set<String> suggestedAddonIds;

  /// A custom roadmap (picked tracks) rather than a ready-made one.
  final bool isCustom;

  /// Full interview: set to run in and every question it may pick from
  /// (tracks, topics and add-ons of the roadmap, up to one level above).
  final String interviewSetId;
  final List<String> interviewQuestionIds;

  /// The learning path: one stage per level, languages mixed.
  final List<RoadmapStage> stages;

  const PositionDetail({
    required this.position,
    required this.option,
    required this.level,
    required this.tracks,
    required this.mockSetId,
    required this.mockQuestionIds,
    required this.mockIsPremium,
    required this.learner,
    this.roadmapId = '',
    this.availableAddons = const [],
    this.suggestedAddonIds = const {},
    this.isCustom = false,
    this.interviewSetId = '',
    this.interviewQuestionIds = const [],
    this.stages = const [],
  });

  /// Main and core tracks (progress counts them), without add-ons.
  List<PositionTrackProgress> get coreTracks =>
      tracks.where((track) => !track.isAddon).toList();

  List<PositionTrackProgress> get addons =>
      tracks.where((track) => track.isAddon).toList();

  int get total => tracks.fold(0, (sum, track) => sum + track.total);

  int get answered => tracks.fold(0, (sum, track) => sum + track.answered);

  double get ratio => total == 0 ? 0 : answered / total;

  @override
  List<Object?> get props => [
        position,
        option,
        level,
        tracks,
        mockSetId,
        mockQuestionIds,
        mockIsPremium,
        learner,
        roadmapId,
        availableAddons,
        suggestedAddonIds,
        isCustom,
        interviewSetId,
        interviewQuestionIds,
        stages,
      ];
}
