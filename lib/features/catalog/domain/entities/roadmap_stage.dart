// Package imports:
import 'package:freezed_annotation/freezed_annotation.dart';

// Project imports:
import 'package:hirebound/features/content/domain/entities/question.dart';

part 'roadmap_stage.freezed.dart';

/// One lesson of a roadmap stage: a few questions of one level, mixed over
/// the roadmap's languages and topics.
@freezed
abstract class RoadmapLesson with _$RoadmapLesson {
  const RoadmapLesson._();

  const factory RoadmapLesson({
    /// Set to start the lesson from, limited to [questionIds].
    required String setId,
    required List<String> questionIds,

    /// Questions of the lesson answered at least once / answered right.
    @Default(0) int answered,
    @Default(0) int correct,
  }) = _RoadmapLesson;

  int get total => questionIds.length;

  bool get isCompleted => answered >= total;
}

/// One level of a track roadmap (Fresher, Junior, ...). A stage opens once
/// the previous one is passed.
@freezed
abstract class RoadmapStage with _$RoadmapStage {
  /// Share of right answers needed to pass a stage.
  static const double passRatio = 0.7;

  const RoadmapStage._();

  const factory RoadmapStage({
    required QuestionLevel level,
    required List<RoadmapLesson> lessons,
    @Default(false) bool unlocked,
  }) = _RoadmapStage;

  int get total => lessons.fold(0, (sum, lesson) => sum + lesson.total);

  int get correct => lessons.fold(0, (sum, lesson) => sum + lesson.correct);

  double get correctRatio => total == 0 ? 0 : correct / total;

  bool get passed => total > 0 && correctRatio >= passRatio;

  /// Correct answers still missing to pass.
  int get correctToPass =>
      passed ? 0 : (total * passRatio).ceil() - correct;
}
