// Package imports:
import 'package:equatable/equatable.dart';

// Project imports:
import 'package:hirebound/features/catalog/domain/entities/explore_dashboard.dart';
import 'package:hirebound/features/content/domain/entities/localized_text.dart';

/// How much of a topic the learner has practiced, as ratios of the topic's
/// questions so it stays consistent with the real question count.
class TopicPractice extends Equatable {
  final double correctRatio;
  final double wrongRatio;

  /// Estimated minutes to finish the topic, `null` when not estimated.
  final int? estimatedMinutes;

  const TopicPractice({
    required this.correctRatio,
    required this.wrongRatio,
    this.estimatedMinutes,
  });

  @override
  List<Object?> get props => [correctRatio, wrongRatio, estimatedMinutes];
}

/// Code question of the day teased at the bottom of a track: one the
/// learner has not answered yet, so it changes once solved.
class DailySnippet extends Equatable {
  /// Question to practice alone from [setId].
  final String questionId;
  final String setId;
  final String code;
  final LocalizedText question;
  final int rewardXp;

  const DailySnippet({
    required this.questionId,
    required this.setId,
    required this.code,
    required this.question,
    required this.rewardXp,
  });

  @override
  List<Object?> get props => [questionId, setId, code, question, rewardXp];
}

/// Learner data of one track.
class TrackLearning extends Equatable {
  final LearnerSummary? learner;
  final bool isSaved;

  /// Technology version label such as "Dart 3.x".
  final String? versionLabel;

  /// Practice per topic id.
  final Map<String, TopicPractice> topicPractice;
  final DailySnippet? dailySnippet;

  const TrackLearning({
    this.learner,
    this.isSaved = false,
    this.versionLabel,
    this.topicPractice = const {},
    this.dailySnippet,
  });

  static const TrackLearning empty = TrackLearning();

  @override
  List<Object?> get props =>
      [learner, isSaved, versionLabel, topicPractice, dailySnippet];
}
