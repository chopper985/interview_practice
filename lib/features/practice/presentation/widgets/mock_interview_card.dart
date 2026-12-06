// Package imports:
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

// Project imports:
import 'package:interview_practice/core/app/colors/app_palette.dart';
import 'package:interview_practice/core/app/languages/data/localization.dart';
import 'package:interview_practice/core/app/themes/data/app_text.dart';
import 'package:interview_practice/core/injection/injection_container.dart';
import 'package:interview_practice/core/navigator/app_router.dart';
import 'package:interview_practice/core/utils/sizer/design_size.dart';
import 'package:interview_practice/features/content/domain/entities/question.dart';
import 'package:interview_practice/features/practice/domain/usecase/pick_mock_interview.dart';
import 'package:interview_practice/features/premium/presentation/cubit/quota_cubit.dart';

/// "Mock interview": questions from every topic of the roadmap, easy to hard,
/// with open questions graded against their key points.
class MockInterviewCard extends StatelessWidget {
  /// Pool set the session runs in (track or position mock set).
  final String setId;

  /// Questions the roadmap allows (level, role and topic filters applied).
  final Iterable<String> candidateIds;
  final int questionCount;
  final int durationMinutes;

  /// Level most questions are picked at; `null` keeps the pool's mix.
  final QuestionLevel? targetLevel;

  /// Full interview: 30 questions by target level, shown as the main card.
  final bool full;

  const MockInterviewCard({
    super.key,
    required this.setId,
    required this.candidateIds,
    required this.questionCount,
    required this.durationMinutes,
    this.targetLevel,
    this.full = false,
  });

  Future<void> _start(BuildContext context) async {
    final isPremium = context.read<QuotaCubit>().state.isPremium;
    final ids = await getIt<PickMockInterview>()(
      candidateIds,
      count: questionCount,
      includePremium: isPremium,
      // A full interview without a roadmap level aims at the highest level
      // the learner's plan opens.
      targetLevel: targetLevel ??
          (full
              ? (isPremium ? QuestionLevel.middle : QuestionLevel.junior)
              : null),
    );
    if (!context.mounted || ids.isEmpty) return;
    await PracticeRoute(setId: setId, only: ids.join(','))
        .push<void>(context);
  }

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(8.dsp);
    final foreground =
        full ? AppPalette.onPrimaryStrong : AppPalette.primary;
    return Material(
      color: full ? AppPalette.primaryStrong : AppPalette.surfaceLow,
      shape: RoundedRectangleBorder(
        borderRadius: radius,
        side: full
            ? BorderSide.none
            : const BorderSide(color: AppPalette.primaryStrong),
      ),
      child: InkWell(
        borderRadius: radius,
        onTap: () => _start(context),
        child: Padding(
          padding: EdgeInsets.all(16.dsp),
          child: Row(
            children: [
              Icon(
                full ? Icons.workspace_premium : Icons.record_voice_over,
                size: 28.dsp,
                color: foreground,
              ),
              SizedBox(width: 12.dsp),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      full
                          ? Strings.fullInterviewTitle.i18n
                          : Strings.mockInterviewTitle.i18n,
                      style: AppText.sans(
                        16,
                        height: 24,
                        weight: FontWeight.w700,
                        color: foreground,
                      ),
                    ),
                    Text(
                      (full
                              ? Strings.fullInterviewSubtitle
                              : Strings.mockInterviewSubtitle)
                          .i18n
                          .fill([questionCount, durationMinutes]),
                      style: AppText.sans(
                        12,
                        height: 16,
                        color: full
                            ? AppPalette.onPrimaryStrong
                            : AppPalette.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
              Icon(
                Icons.play_circle_fill,
                size: 32.dsp,
                color: foreground,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
