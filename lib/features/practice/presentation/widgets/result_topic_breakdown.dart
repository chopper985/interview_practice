// Package imports:
import 'package:material_ui/material_ui.dart';

// Project imports:
import 'package:interview_practice/core/app/colors/app_palette.dart';
import 'package:interview_practice/core/app/languages/data/localization.dart';
import 'package:interview_practice/core/app/themes/data/app_text.dart';
import 'package:interview_practice/core/utils/sizer/design_size.dart';
import 'package:interview_practice/features/content/presentation/extensions/localized_text_extension.dart';
import 'package:interview_practice/features/practice/domain/entities/practice_bundle.dart';
import 'package:interview_practice/features/practice/domain/entities/session_result.dart';

/// Score per topic (weakest first), shown when a session covers several
/// topics such as a mock interview. Self-graded open answers count.
class ResultTopicBreakdown extends StatelessWidget {
  final ResultBundle bundle;

  const ResultTopicBreakdown({super.key, required this.bundle});

  /// Below this share of correct answers a topic is flagged for review.
  static const double weakThreshold = 0.5;

  @override
  Widget build(BuildContext context) {
    final correct = <String, int>{};
    final total = <String, int>{};
    final names = <String, String>{};
    final multiTrack = bundle.tracks.length > 1;
    for (final item in bundle.result.items) {
      if (!item.status.isGraded) continue;
      final question = bundle.questions[item.questionId];
      if (question == null) continue;
      final key = '${question.trackId}.${question.topicId}';
      final track = bundle.tracks[question.trackId] ?? bundle.track;
      final topic =
          track.topicById(question.topicId)?.name.text ?? question.topicId;
      names[key] = multiTrack ? '${track.name.text} · $topic' : topic;
      total[key] = (total[key] ?? 0) + 1;
      if (item.status == AnswerStatus.correct) {
        correct[key] = (correct[key] ?? 0) + 1;
      }
    }
    if (total.length < 2) return const SizedBox.shrink();
    double ratio(String key) => (correct[key] ?? 0) / total[key]!;
    final keys = total.keys.toList()
      ..sort((a, b) => ratio(a).compareTo(ratio(b)));

    return Container(
      padding: EdgeInsets.all(16.dsp),
      decoration: BoxDecoration(
        color: AppPalette.surfaceContainer,
        borderRadius: BorderRadius.circular(12.dsp),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            Strings.resultByTopicTitle.i18n,
            style: AppText.sans(16, height: 24, weight: FontWeight.w600),
          ),
          SizedBox(height: 12.dsp),
          for (final key in keys) ...[
            Row(
              children: [
                Expanded(
                  child: Text(
                    names[key]!,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppText.sans(13, height: 18),
                  ),
                ),
                if (ratio(key) < weakThreshold)
                  Padding(
                    padding: EdgeInsets.only(right: 8.dsp),
                    child: Text(
                      Strings.resultTopicWeak.i18n,
                      style:
                          AppText.mono(10, height: 14, color: AppPalette.error),
                    ),
                  ),
                Text(
                  '${correct[key] ?? 0}/${total[key]}',
                  style:
                      AppText.mono(12, height: 16, color: AppPalette.primary),
                ),
              ],
            ),
            SizedBox(height: 4.dsp),
            ClipRRect(
              borderRadius: BorderRadius.circular(999),
              child: LinearProgressIndicator(
                value: ratio(key),
                minHeight: 6.dsp,
                color: ratio(key) < weakThreshold
                    ? AppPalette.error
                    : AppPalette.teal,
                backgroundColor: AppPalette.surfaceHigh,
              ),
            ),
            SizedBox(height: 10.dsp),
          ],
        ],
      ),
    );
  }
}
