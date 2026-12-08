// Dart imports:
import 'dart:io';

// Flutter imports:
import 'package:flutter/foundation.dart';

/// Switches for testing on a device. They apply to every build mode
/// (debug, profile and release) but never in `flutter test`.
///
/// WARNING: set every switch back to `false` before building for the store.
class DevConfig {
  const DevConfig._();

  /// Treat the learner as Premium (Middle/Senior sets, 10 sessions a day, no
  /// ads) without buying anything. Set to `false` to test the free plan.
  static const bool _forcePremium = true;

  static bool get forcePremium => _forcePremium && !_isFlutterTest;

  static bool get _isFlutterTest =>
      !kIsWeb && Platform.environment.containsKey('FLUTTER_TEST');
}
