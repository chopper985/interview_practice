// Package imports:
import 'package:material_ui/material_ui.dart';

// Project imports:
import 'package:interview_practice/core/app/colors/app_palette.dart';
import 'package:interview_practice/core/app/languages/data/localization.dart';
import 'package:interview_practice/core/app/themes/data/app_text.dart';
import 'package:interview_practice/core/utils/sizer/design_size.dart';
import 'package:interview_practice/features/content/presentation/extensions/localized_text_extension.dart';
import 'package:interview_practice/features/content/presentation/extensions/question_level_label.dart';
import 'package:interview_practice/features/practice/domain/entities/interview_history.dart';
import 'package:interview_practice/features/practice/presentation/widgets/hub_sections.dart';

/// Next step after the latest full interviews.
class InterviewSuggestionCard extends StatelessWidget {
  final InterviewSuggestion suggestion;

  const InterviewSuggestionCard({super.key, required this.suggestion});

  @override
  Widget build(BuildContext context) {
    final (icon, color, text) = switch (suggestion) {
      InterviewLevelUp(:final level, :final next) => (
          Icons.rocket_launch_rounded,
          AppPalette.teal,
          Strings.interviewSuggestLevelUp.i18n.fill([
            level.label,
            InterviewSuggestion.levelUpStreak,
            next.label,
          ]),
        ),
      InterviewKeepGoing(:final level, :final streak) => (
          Icons.trending_up_rounded,
          AppPalette.primary,
          Strings.interviewSuggestKeepGoing.i18n.fill([
            level.label,
            streak,
            InterviewSuggestion.levelUpStreak,
          ]),
        ),
      InterviewReview(:final level, :final topics) => (
          Icons.menu_book_rounded,
          AppPalette.error,
          topics.isEmpty
              ? Strings.interviewSuggestRetry.i18n.fill([level.label])
              : Strings.interviewSuggestReview.i18n.fill([
                  level.label,
                  topics.map((topic) => topic.text).join(', '),
                ]),
        ),
    };
    return Container(
      padding: EdgeInsets.all(16.dsp),
      decoration: BoxDecoration(
        color: AppPalette.surfaceContainer,
        borderRadius: BorderRadius.circular(12.dsp),
        border: Border.all(color: color),
      ),
      child: Row(
        children: [
          Icon(icon, size: 28.dsp, color: color),
          SizedBox(width: 12.dsp),
          Expanded(
            child: Text(
              text,
              style: AppText.sans(14, height: 20, weight: FontWeight.w600),
            ),
          ),
        ],
      ),
    );
  }
}

/// Score of the recent interviews as bars, oldest on the left; teal when
/// passed, red when not.
class InterviewTrendChart extends StatelessWidget {
  /// Newest first, as in [InterviewHistory.attempts].
  final List<InterviewAttempt> attempts;

  const InterviewTrendChart({super.key, required this.attempts});

  static const int maxBars = 10;

  @override
  Widget build(BuildContext context) {
    final shown = attempts.take(maxBars).toList().reversed.toList();
    final height = 96.dsp;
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
            Strings.interviewHistoryTrend.i18n,
            style: AppText.sans(14, height: 20, weight: FontWeight.w600),
          ),
          SizedBox(height: 12.dsp),
          SizedBox(
            height: height + 20.dsp,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                for (final attempt in shown)
                  Expanded(
                    child: Padding(
                      padding: EdgeInsets.symmetric(horizontal: 3.dsp),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          Text(
                            '${(attempt.verdict.ratio * 100).round()}',
                            style: AppText.mono(10, height: 14),
                          ),
                          SizedBox(height: 2.dsp),
                          Container(
                            height: (height * attempt.verdict.ratio)
                                .clamp(4.dsp, height),
                            decoration: BoxDecoration(
                              color: attempt.verdict.passed
                                  ? AppPalette.teal
                                  : AppPalette.error,
                              borderRadius: BorderRadius.vertical(
                                top: Radius.circular(4.dsp),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                // Keep bar widths steady while there are few attempts.
                for (var i = shown.length; i < maxBars; i++)
                  const Expanded(child: SizedBox.shrink()),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// One past interview: title, kind, date, verdict and score.
class InterviewAttemptRow extends StatelessWidget {
  final InterviewAttempt attempt;
  final VoidCallback onTap;

  const InterviewAttemptRow({
    super.key,
    required this.attempt,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final verdict = attempt.verdict;
    final localizations = MaterialLocalizations.of(context);
    final date = localizations.formatShortMonthDay(attempt.submittedAt);
    final kind = attempt.isFull
        ? Strings.interviewKindFull.i18n
        : Strings.interviewKindMock.i18n;
    final status = (verdict.passed
            ? Strings.interviewVerdictPass
            : Strings.interviewVerdictFail)
        .i18n
        .fill([verdict.level.label]);
    final percent = (verdict.ratio * 100).round();
    return HubRow(
      trackId: attempt.trackId,
      title: attempt.title.text,
      subtitle: '$kind · $date · $status',
      onTap: onTap,
      trailing: Text(
        '$percent%',
        style: AppText.mono(
          16,
          height: 24,
          weight: FontWeight.w700,
          color: verdict.passed ? AppPalette.teal : AppPalette.error,
        ),
      ),
    );
  }
}
