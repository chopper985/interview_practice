// Flutter imports:
import 'package:flutter/services.dart';

// Package imports:
import 'package:injectable/injectable.dart';

@lazySingleton
class ContentAssetDataSource {
  static const String root = 'assets/content';

  /// Raw bytes of every bundled content file, keyed by path relative to
  /// [root]. Decoding is left to the caller so it can run off the UI isolate.
  Future<Map<String, Uint8List>> readAll() async {
    final manifest = await AssetManifest.loadFromAssetBundle(rootBundle);
    final paths = manifest
        .listAssets()
        .where((path) => path.startsWith('$root/') && path.endsWith('.json'));
    final entries = await Future.wait(
      paths.map((path) async {
        final data = await rootBundle.load(path);
        return MapEntry(
          path.substring(root.length + 1),
          data.buffer.asUint8List(data.offsetInBytes, data.lengthInBytes),
        );
      }),
    );
    return Map.fromEntries(entries);
  }
}
