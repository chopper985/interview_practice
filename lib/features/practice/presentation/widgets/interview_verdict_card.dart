// Package imports:
import 'package:material_ui/material_ui.dart';

// Project imports:
import 'package:interview_practice/core/app/colors/app_palette.dart';
import 'package:interview_practice/core/app/languages/data/localization.dart';
import 'package:interview_practice/core/app/themes/data/app_text.dart';
import 'package:interview_practice/core/navigator/app_router.dart';
import 'package:interview_practice/core/utils/sizer/design_size.dart';
import 'package:interview_practice/features/content/presentation/extensions/localized_text_extension.dart';
import 'package:interview_practice/features/content/presentation/extensions/question_level_label.dart';
import 'package:interview_practice/features/practice/domain/entities/practice_bundle.dart';
import 'package:interview_practice/features/practice/domain/usecase/evaluate_interview.dart';

/// Verdict of a full interview: passed or not at the level most questions
/// were asked at, the weakest topics, and a link to the interview progress.
class InterviewVerdictCard extends StatelessWidget {
  final ResultBundle bundle;

  const InterviewVerdictCard({super.key, required this.bundle});

  @override
  Widget build(BuildContext context) {
    final verdict = const EvaluateInterview()(
      bundle.result,
      questionOf: (id) => bundle.questions[id],
      trackOf: (id) => bundle.tracks[id] ?? bundle.track,
    );
    if (verdict == null) return const SizedBox.shrink();
    final passed = verdict.passed;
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
                      .fill([verdict.level.label]),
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
                    verdict.correct,
                    verdict.graded,
                    verdict.needed,
                  ]),
                  style: AppText.sans(
                    13,
                    height: 18,
                    color: AppPalette.onSurfaceVariant,
                  ),
                ),
                if (verdict.weakTopics.isNotEmpty) ...[
                  SizedBox(height: 4.dsp),
                  Text(
                    Strings.interviewVerdictWeak.i18n.fill([
                      verdict.weakTopics.map((topic) => topic.text).join(', '),
                    ]),
                    style: AppText.sans(13, height: 18),
                  ),
                ],
                SizedBox(height: 8.dsp),
                GestureDetector(
                  onTap: () =>
                      const InterviewHistoryRoute().push<void>(context),
                  child: Text(
                    Strings.interviewProgressLink.i18n,
                    style: AppText.sans(
                      13,
                      height: 18,
                      weight: FontWeight.w600,
                      color: AppPalette.primary,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
