// Flutter imports:
import 'package:flutter/foundation.dart';

/// Banner and interstitial ads for free learners.
abstract class AdsRepository {
  /// Asks for consent where required (EU/UK) and starts the SDK. Safe to
  /// call more than once; does nothing when ads are not configured.
  Future<void> initialize();

  /// Ready to request ads: configured, started and consent allows it.
  bool get canRequestAds;

  /// [canRequestAds] as it changes, so banners appear once the SDK starts.
  ValueListenable<bool> get ready;

  /// Shows the preloaded interstitial; completes when it is closed, or at
  /// once when none is ready. Returns whether one was shown.
  Future<bool> showInterstitial();
}
