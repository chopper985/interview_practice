// Package imports:
import 'package:equatable/equatable.dart';

// Project imports:
import 'package:interview_practice/features/content/domain/entities/question.dart';

/// A roadmap the learner follows up to one level (Junior covers Fresher and
/// Junior questions):
/// - a language roadmap (one track);
/// - a ready-made roadmap (an option of a job position plus its core tracks);
/// - a custom roadmap (several tracks picked by the learner, merged).
/// Ready-made and custom roadmaps may carry add-on modules (Firebase, AWS…).
class UserRoadmap extends Equatable {
  /// The track, or the main track of a position roadmap (for its icon).
  final String trackId;
  final QuestionLevel level;
  final DateTime addedAt;
  final String? positionId;
  final String? optionId;

  /// Tracks of a custom roadmap, in pick order; empty otherwise.
  final List<String> trackIds;

  /// Add-on modules added to the roadmap.
  final List<String> addonIds;

  const UserRoadmap({
    required this.trackId,
    required this.level,
    required this.addedAt,
    this.positionId,
    this.optionId,
    this.trackIds = const [],
    this.addonIds = const [],
  });

  bool get isPosition => positionId != null;

  bool get isCustom => positionId == null && trackIds.isNotEmpty;

  /// Shown as a list of tracks (ready-made or custom), not a single track.
  bool get isBundle => isPosition || isCustom;

  /// One roadmap per track (or position option, or set of tracks) and level;
  /// add-ons can change without making a new roadmap.
  String get id => isPosition
      ? positionIdOf(positionId!, optionId!, level)
      : isCustom
          ? customIdOf(trackIds, level)
          : idOf(trackId, level);

  static String customIdOf(List<String> trackIds, QuestionLevel level) =>
      'custom:${([...trackIds]..sort()).join('+')}:${level.name}';

  UserRoadmap copyWith({List<String>? addonIds}) => UserRoadmap(
        trackId: trackId,
        level: level,
        addedAt: addedAt,
        positionId: positionId,
        optionId: optionId,
        trackIds: trackIds,
        addonIds: addonIds ?? this.addonIds,
      );

  static String idOf(String trackId, QuestionLevel level) =>
      '$trackId:${level.name}';

  static String positionIdOf(
    String positionId,
    String optionId,
    QuestionLevel level,
  ) =>
      'position:$positionId:$optionId:${level.name}';

  /// Levels included, easiest first.
  List<QuestionLevel> get levels =>
      QuestionLevel.values.where((l) => l.index <= level.index).toList();

  bool includes(QuestionLevel questionLevel) =>
      questionLevel.index <= level.index;

  @override
  List<Object?> get props =>
      [trackId, level, addedAt, positionId, optionId, trackIds, addonIds];
}
