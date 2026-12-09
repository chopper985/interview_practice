// Package imports:
import 'package:injectable/injectable.dart';

// Project imports:
import 'package:hirebound/core/utils/dio_api/result.dart';
import 'package:hirebound/features/catalog/domain/entities/track_detail.dart';
import 'package:hirebound/features/catalog/domain/repositories/catalog_repository.dart';
import 'package:hirebound/features/content/domain/entities/question.dart';

@injectable
class GetTrackDetail {
  final CatalogRepository _repository;

  GetTrackDetail(this._repository);

  Future<Result<TrackDetail>> call(
    String trackId, {
    QuestionLevel? maxLevel,
    String? positionId,
    List<String>? topicIds,
  }) =>
      _repository.getTrackDetail(
        trackId,
        maxLevel: maxLevel,
        positionId: positionId,
        topicIds: topicIds,
      );
}
