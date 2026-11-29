// Project imports:
import 'package:interview_practice/core/utils/dio_api/result.dart';
import 'package:interview_practice/features/catalog/domain/entities/explore_dashboard.dart';
import 'package:interview_practice/features/catalog/domain/entities/position_detail.dart';
import 'package:interview_practice/features/catalog/domain/entities/track_detail.dart';
import 'package:interview_practice/features/catalog/domain/entities/track_overview.dart';
import 'package:interview_practice/features/catalog/domain/entities/user_roadmap.dart';
import 'package:interview_practice/features/content/domain/entities/position.dart';
import 'package:interview_practice/features/content/domain/entities/question.dart';

abstract class CatalogRepository {
  /// All tracks in display order, available or not.
  Future<Result<List<TrackOverview>>> getTracks();

  /// Learner data for Explore, computed from practice history.
  Future<ExploreDashboard> getDashboard();

  /// Job positions defined by the content.
  Future<Result<List<Position>>> getPositions();

  /// Tracks, add-ons and progress of a ready-made (position) or custom
  /// roadmap up to its level; fails with `TrackNotFoundFailure` when its
  /// position, option or tracks are unknown.
  Future<Result<PositionDetail>> getRoadmapDetail(UserRoadmap roadmap);

  /// Fires when practice history changes, so learner data should be reloaded.
  Stream<void> get progressChanges;

  /// Fails with `TrackNotFoundFailure` when the track is missing or not
  /// available. [maxLevel] keeps questions up to that level, and only the
  /// sets whose questions all fit. [positionId] keeps only the topics meant
  /// for that position (and the sets made of them); [topicIds] keeps only
  /// those topics (a ready-made roadmap's selection).
  Future<Result<TrackDetail>> getTrackDetail(
    String trackId, {
    QuestionLevel? maxLevel,
    String? positionId,
    List<String>? topicIds,
  });
}
