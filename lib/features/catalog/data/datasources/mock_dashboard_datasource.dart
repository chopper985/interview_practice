// Package imports:
import 'package:injectable/injectable.dart';

// Project imports:
import 'package:hirebound/features/catalog/domain/entities/explore_dashboard.dart';

/// MOCK: editorial content with no real source yet. Learner data comes from
/// the profile and practice history.
@lazySingleton
class MockDashboardDataSource {
  DailyChallenge get dailyChallenge => const DailyChallenge(
        setId: 'flutter.set.junior',
        title: 'Flutter: Lifecycle, State & Form',
        rewardXp: 50,
      );

  String? versionLabel(String trackId) => _versionLabels[trackId];

  static const Map<String, String> _versionLabels = {
    'flutter': 'Dart 3.x',
    'dart': 'Dart 3.x',
  };
}
