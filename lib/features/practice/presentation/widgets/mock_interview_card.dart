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

  const MockInterviewCard({
    super.key,
    required this.setId,
    required this.candidateIds,
    required this.questionCount,
    required this.durationMinutes,
  });

  Future<void> _start(BuildContext context) async {
    final isPremium = context.read<QuotaCubit>().state.isPremium;
    final ids = await getIt<PickMockInterview>()(
      candidateIds,
      count: questionCount,
      includePremium: isPremium,
    );
    if (!context.mounted || ids.isEmpty) return;
    await PracticeRoute(setId: setId, only: ids.join(','))
        .push<void>(context);
  }

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(8.dsp);
    return Material(
      color: AppPalette.primaryStrong,
      borderRadius: radius,
      child: InkWell(
        borderRadius: radius,
        onTap: () => _start(context),
        child: Padding(
          padding: EdgeInsets.all(16.dsp),
          child: Row(
            children: [
              Icon(
                Icons.record_voice_over,
                size: 28.dsp,
                color: AppPalette.onPrimaryStrong,
              ),
              SizedBox(width: 12.dsp),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      Strings.mockInterviewTitle.i18n,
                      style: AppText.sans(
                        16,
                        height: 24,
                        weight: FontWeight.w700,
                        color: AppPalette.onPrimaryStrong,
                      ),
                    ),
                    Text(
                      Strings.mockInterviewSubtitle.i18n
                          .fill([questionCount, durationMinutes]),
                      style: AppText.sans(
                        12,
                        height: 16,
                        color: AppPalette.onPrimaryStrong,
                      ),
                    ),
                  ],
                ),
              ),
              Icon(
                Icons.play_circle_fill,
                size: 32.dsp,
                color: AppPalette.onPrimaryStrong,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
