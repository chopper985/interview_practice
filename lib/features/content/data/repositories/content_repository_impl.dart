// Dart imports:
import 'dart:convert';
import 'dart:isolate';

// Flutter imports:
import 'package:flutter/foundation.dart';

// Package imports:
import 'package:injectable/injectable.dart';

// Project imports:
import 'package:interview_practice/core/utils/dio_api/result.dart';
import 'package:interview_practice/features/content/data/datasources/content_asset_datasource.dart';
import 'package:interview_practice/features/content/data/parsers/content_parser.dart';
import 'package:interview_practice/features/content/domain/entities/content_catalog.dart';
import 'package:interview_practice/features/content/domain/entities/content_failure.dart';
import 'package:interview_practice/features/content/domain/entities/content_issue.dart';
import 'package:interview_practice/features/content/domain/repositories/content_repository.dart';
import 'package:interview_practice/features/content/domain/usecase/validate_content.dart';

@LazySingleton(as: ContentRepository)
class ContentRepositoryImpl implements ContentRepository {
  final ContentAssetDataSource _dataSource;

  ContentRepositoryImpl(this._dataSource);

  /// Bundled content never changes at runtime, so a valid catalog is cached.
  ContentCatalog? _catalog;

  /// Shared by concurrent first calls so the content is parsed only once.
  Future<Result<ContentCatalog>>? _loading;

  @override
  Future<Result<ContentCatalog>> loadCatalog() {
    final cached = _catalog;
    if (cached != null) return Future.value(Result.success(cached));
    return _loading ??= _load().whenComplete(() => _loading = null);
  }

  Future<Result<ContentCatalog>> _load() async {
    // Decoding every track's JSON takes long enough to drop frames: only the
    // asset reads stay here, parsing runs on a background isolate.
    final files = await _dataSource.readAll();
    final (catalog, issues) = await Isolate.run(
      () => _build(files),
      debugName: 'content-catalog',
    );
    if (catalog == null) return Result.failure(ContentFailure(issues));
    _catalog = catalog;
    return Result.success(catalog);
  }
}

/// Parses (and outside release, validates) the bundled content.
Future<(ContentCatalog?, List<ContentIssue>)> _build(
  Map<String, Uint8List> files,
) async {
  final parsed = await const ContentParser().parse((path) async {
    final bytes = files[path];
    return bytes == null ? null : utf8.decode(bytes);
  });
  final issues = [
    ...parsed.issues,
    // Bundled content is validated by tests and tool/validate_content.dart;
    // release builds skip the full check to start faster.
    if (!kReleaseMode) ...const ValidateContent()(parsed.catalog),
  ];
  if (issues.isNotEmpty) return (null, issues);

  // Topic sets are generated after validation: they are not authored.
  return (parsed.catalog.withTopicSets(), const <ContentIssue>[]);
}
