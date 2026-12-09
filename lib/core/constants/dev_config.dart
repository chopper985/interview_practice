// Dart imports:
import 'dart:io';

// Flutter imports:
import 'package:flutter/foundation.dart';

/// Switches for testing on a device. They only apply to debug builds
/// (`flutter run`); profile and release builds and `flutter test` always
/// ignore them, so a store build can never unlock Premium for free.
class DevConfig {
  const DevConfig._();

  /// Treat the learner as Premium (Middle/Senior sets, 10 sessions a day, no
  /// ads) without buying anything. Set to `false` to test the free plan.
  static const bool _forcePremium = false;

  static bool get forcePremium =>
      kDebugMode && _forcePremium && !_isFlutterTest;

  static bool get _isFlutterTest =>
      !kIsWeb && Platform.environment.containsKey('FLUTTER_TEST');
}
