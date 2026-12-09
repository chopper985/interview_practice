// Project imports:
import 'package:hirebound/core/utils/dio_api/result.dart';
import 'package:hirebound/features/content/domain/entities/content_catalog.dart';

abstract class ContentRepository {
  /// Loads and validates bundled content. Fails with `ContentFailure` when the
  /// data is invalid.
  Future<Result<ContentCatalog>> loadCatalog();
}
