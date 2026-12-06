// Dart imports:
import 'dart:math' as math;

// Package imports:
import 'package:material_ui/material_ui.dart';

// Project imports:
import 'package:interview_practice/core/app/colors/app_palette.dart';
import 'package:interview_practice/core/app/languages/data/localization.dart';
import 'package:interview_practice/core/app/themes/data/app_text.dart';
import 'package:interview_practice/core/utils/sizer/design_size.dart';
import 'package:interview_practice/features/content/domain/entities/question.dart';
import 'package:interview_practice/features/content/presentation/extensions/localized_text_extension.dart';
import 'package:interview_practice/features/content/presentation/extensions/question_level_label.dart';
import 'package:interview_practice/features/practice/domain/entities/practice_bundle.dart';
import 'package:interview_practice/features/practice/domain/entities/session_result.dart';
import 'package:interview_practice/features/practice/presentation/widgets/result_topic_breakdown.dart';

/// Verdict of a full interview: passed or not at the level most questions
/// were asked at, and the weakest topics to review next.
class InterviewVerdictCard extends StatelessWidget {
  final ResultBundle bundle;

  const InterviewVerdictCard({super.key, required this.bundle});

  /// Share of graded answers needed to pass.
  static const double passRatio = 0.7;

  /// Weak topics listed at most.
  static const int maxWeakTopics = 3;

  @override
  Widget build(BuildContext context) {
    final result = bundle.result;
    final graded = result.gradedCount;
    if (graded == 0) return const SizedBox.shrink();

    final levels = <QuestionLevel, int>{};
    final correct = <String, int>{};
    final total = <String, int>{};
    final names = <String, String>{};
    for (final item in result.items) {
      final question = bundle.questions[item.questionId];
      if (question == null) continue;
      levels[question.level] = (levels[question.level] ?? 0) + 1;
      if (!item.status.isGraded) continue;
      final key = '${question.trackId}.${question.topicId}';
      final track = bundle.tracks[question.trackId] ?? bundle.track;
      names[key] =
          track.topicById(question.topicId)?.name.text ?? question.topicId;
      total[key] = (total[key] ?? 0) + 1;
      if (item.status == AnswerStatus.correct) {
        correct[key] = (correct[key] ?? 0) + 1;
      }
    }
    final level = levels.entries
        .reduce((a, b) => b.value > a.value ? b : a)
        .key;
    final needed = (graded * passRatio).ceil();
    final passed = result.correctCount >= needed;
    double ratio(String key) => (correct[key] ?? 0) / total[key]!;
    final weak = (total.keys
            .where((key) => ratio(key) < ResultTopicBreakdown.weakThreshold)
            .toList()
          ..sort((a, b) => ratio(a).compareTo(ratio(b))))
        .take(maxWeakTopics)
        .map((key) => names[key]!)
        .toList();
    final color = passed ? AppPalette.teal : AppPalette.error;

    return Container(
      padding: EdgeInsets.all(16.dsp),
      decoration: BoxDecoration(
        color: AppPalette.surfaceContainer,
        borderRadius: BorderRadius.circular(12.dsp),
        border: Border.all(color: color),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            passed ? Icons.verified_rounded : Icons.trending_up_rounded,
            size: 28.dsp,
            color: color,
          ),
          SizedBox(width: 12.dsp),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  (passed
                          ? Strings.interviewVerdictPass
                          : Strings.interviewVerdictFail)
                      .i18n
                      .fill([level.label]),
                  style: AppText.sans(
                    16,
                    height: 24,
                    weight: FontWeight.w700,
                    color: color,
                  ),
                ),
                SizedBox(height: 4.dsp),
                Text(
                  Strings.interviewVerdictScore.i18n.fill([
                    result.correctCount,
                    graded,
                    math.min(needed, graded),
                  ]),
                  style: AppText.sans(
                    13,
                    height: 18,
                    color: AppPalette.onSurfaceVariant,
                  ),
                ),
                if (weak.isNotEmpty) ...[
                  SizedBox(height: 4.dsp),
                  Text(
                    Strings.interviewVerdictWeak.i18n.fill([weak.join(', ')]),
                    style: AppText.sans(13, height: 18),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}
