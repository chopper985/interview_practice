// Dart imports:
import 'dart:async';

// Flutter imports:
import 'package:flutter/foundation.dart';

// Package imports:
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:injectable/injectable.dart';

// Project imports:
import 'package:interview_practice/core/constants/admob_config.dart';
import 'package:interview_practice/features/ads/domain/repositories/ads_repository.dart';

@LazySingleton(as: AdsRepository)
class AdMobAdsRepository implements AdsRepository {
  Future<void>? _initializing;
  final ValueNotifier<bool> _ready = ValueNotifier(false);
  InterstitialAd? _interstitial;
  bool _loadingInterstitial = false;

  bool get _configured =>
      AdMobConfig.bannerId.isNotEmpty || AdMobConfig.interstitialId.isNotEmpty;

  @override
  bool get canRequestAds => _ready.value;

  @override
  ValueListenable<bool> get ready => _ready;

  @override
  Future<void> initialize() => _initializing ??= _initialize();

  Future<void> _initialize() async {
    if (!_configured || kIsWeb) return;
    try {
      await _gatherConsent();
      if (!await ConsentInformation.instance.canRequestAds()) return;
      await MobileAds.instance.initialize();
      _ready.value = true;
      _loadInterstitial();
    } catch (error) {
      debugPrint('Ads disabled: $error');
    }
  }

  /// Updates the consent status and shows the consent form when the
  /// learner's region requires one. Errors keep the previous status.
  Future<void> _gatherConsent() {
    final done = Completer<void>();
    ConsentInformation.instance.requestConsentInfoUpdate(
      ConsentRequestParameters(),
      () => ConsentForm.loadAndShowConsentFormIfRequired((_) {
        if (!done.isCompleted) done.complete();
      }),
      (_) {
        if (!done.isCompleted) done.complete();
      },
    );
    return done.future;
  }

  void _loadInterstitial() {
    final unitId = AdMobConfig.interstitialId;
    if (unitId.isEmpty || _interstitial != null || _loadingInterstitial) {
      return;
    }
    _loadingInterstitial = true;
    InterstitialAd.load(
      adUnitId: unitId,
      request: const AdRequest(),
      adLoadCallback: InterstitialAdLoadCallback(
        onAdLoaded: (ad) {
          _loadingInterstitial = false;
          _interstitial = ad;
        },
        onAdFailedToLoad: (error) {
          _loadingInterstitial = false;
          debugPrint('Interstitial failed to load: $error');
        },
      ),
    );
  }

  @override
  Future<bool> showInterstitial() async {
    final ad = _interstitial;
    if (!canRequestAds || ad == null) {
      if (canRequestAds) _loadInterstitial();
      return false;
    }
    _interstitial = null;
    final closed = Completer<void>();
    void finish(InterstitialAd ad) {
      ad.dispose();
      if (!closed.isCompleted) closed.complete();
      _loadInterstitial();
    }

    ad.fullScreenContentCallback = FullScreenContentCallback(
      onAdDismissedFullScreenContent: finish,
      onAdFailedToShowFullScreenContent: (ad, _) => finish(ad),
    );
    await ad.show();
    await closed.future;
    return true;
  }
}
