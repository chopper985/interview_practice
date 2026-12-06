// Package imports:
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:material_ui/material_ui.dart';

// Project imports:
import 'package:interview_practice/core/constants/admob_config.dart';
import 'package:interview_practice/core/injection/injection_container.dart';
import 'package:interview_practice/features/ads/domain/repositories/ads_repository.dart';
import 'package:interview_practice/features/premium/domain/entities/practice_quota.dart';
import 'package:interview_practice/features/premium/presentation/cubit/quota_cubit.dart';

/// Adaptive banner across the full width for free learners; takes no space
/// for Premium learners, until the ads SDK is ready, before the ad loads or
/// when it fails, and where ads are not set up at all.
class AdBanner extends StatelessWidget {
  const AdBanner({super.key});

  @override
  Widget build(BuildContext context) {
    if (!getIt.isRegistered<AdsRepository>()) return const SizedBox.shrink();
    return ValueListenableBuilder<bool>(
      valueListenable: getIt<AdsRepository>().ready,
      builder: (context, ready, _) => !ready
          ? const SizedBox.shrink()
          : BlocSelector<QuotaCubit, PracticeQuota, bool>(
              selector: (quota) => quota.isPremium,
              builder: (context, isPremium) => isPremium
                  ? const SizedBox.shrink()
                  : LayoutBuilder(
                      builder: (context, constraints) =>
                          _BannerSlot(width: constraints.maxWidth.truncate()),
                    ),
            ),
    );
  }
}

class _BannerSlot extends StatefulWidget {
  final int width;

  const _BannerSlot({required this.width});

  @override
  State<_BannerSlot> createState() => _BannerSlotState();
}

class _BannerSlotState extends State<_BannerSlot> {
  final ValueNotifier<BannerAd?> _loaded = ValueNotifier(null);
  BannerAd? _ad;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final unitId = AdMobConfig.bannerId;
    if (unitId.isEmpty || widget.width <= 0) return;
    final size =
        await AdSize.getLargeAnchoredAdaptiveBannerAdSize(
      widget.width,
    );
    if (!mounted || size == null) return;
    _ad = BannerAd(
      adUnitId: unitId,
      size: size,
      request: const AdRequest(),
      listener: BannerAdListener(
        onAdLoaded: (ad) {
          if (mounted) _loaded.value = ad as BannerAd;
        },
        onAdFailedToLoad: (ad, _) => ad.dispose(),
      ),
    )..load();
  }

  @override
  void dispose() {
    _ad?.dispose();
    _loaded.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<BannerAd?>(
      valueListenable: _loaded,
      builder: (context, ad, _) => ad == null
          ? const SizedBox.shrink()
          : SafeArea(
              top: false,
              child: SizedBox(
                width: ad.size.width.toDouble(),
                height: ad.size.height.toDouble(),
                child: AdWidget(ad: ad),
              ),
            ),
    );
  }
}
