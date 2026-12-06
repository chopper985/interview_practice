// Package imports:
import 'package:injectable/injectable.dart';

// Project imports:
import 'package:interview_practice/features/ads/domain/repositories/ads_repository.dart';
import 'package:interview_practice/features/premium/domain/usecase/practice_access.dart';

/// Whether ads may be shown now: never to Premium learners.
@injectable
class ShouldShowAds {
  final AdsRepository _ads;
  final PracticeAccess _access;

  ShouldShowAds(this._ads, this._access);

  bool call() => _ads.canRequestAds && !_access.quota.isPremium;
}

/// An interstitial between a finished session and its result, at most once
/// every [sessionsBetween] sessions so practice is not interrupted often.
@lazySingleton
class ShowInterstitialAfterSession {
  static const int sessionsBetween = 3;

  final AdsRepository _ads;
  final ShouldShowAds _shouldShow;
  int _sessionsSinceLast = 0;

  ShowInterstitialAfterSession(this._ads, this._shouldShow);

  Future<void> call() async {
    _sessionsSinceLast++;
    if (_sessionsSinceLast < sessionsBetween || !_shouldShow()) return;
    if (await _ads.showInterstitial()) _sessionsSinceLast = 0;
  }
}
