// Flutter imports:
import 'package:flutter/foundation.dart';

/// AdMob ad unit ids (AdMob console > Apps > Ad units).
///
/// Debug builds always use Google's test units, so real ads are never
/// clicked during development. A release build only shows ads once the real
/// unit ids are filled in; leave them empty to ship without ads.
///
/// The AdMob *app* ids live in `android/app/src/main/AndroidManifest.xml`
/// (`com.google.android.gms.ads.APPLICATION_ID`) and `ios/Runner/Info.plist`
/// (`GADApplicationIdentifier`); they currently hold Google's sample app ids
/// and must be replaced together with the units below.
class AdMobConfig {
  const AdMobConfig._();

  static const String androidBannerId = '';
  static const String androidInterstitialId = '';
  static const String iosBannerId = '';
  static const String iosInterstitialId = '';

  // Google's test units: https://developers.google.com/admob/flutter/test-ads
  static const String _testAndroidBanner =
      'ca-app-pub-3940256099942544/9214589741';
  static const String _testAndroidInterstitial =
      'ca-app-pub-3940256099942544/1033173712';
  static const String _testIosBanner = 'ca-app-pub-3940256099942544/2435281174';
  static const String _testIosInterstitial =
      'ca-app-pub-3940256099942544/4411468910';

  static bool get _isIos => defaultTargetPlatform == TargetPlatform.iOS;

  static String get bannerId => kReleaseMode
      ? (_isIos ? iosBannerId : androidBannerId)
      : (_isIos ? _testIosBanner : _testAndroidBanner);

  static String get interstitialId => kReleaseMode
      ? (_isIos ? iosInterstitialId : androidInterstitialId)
      : (_isIos ? _testIosInterstitial : _testAndroidInterstitial);
}
