// Package imports:
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

// Project imports:
import 'package:interview_practice/core/app/colors/app_palette.dart';
import 'package:interview_practice/core/app/languages/data/localization.dart';
import 'package:interview_practice/core/app/themes/data/app_text.dart';
import 'package:interview_practice/core/navigator/app_router.dart';
import 'package:interview_practice/core/utils/sizer/design_size.dart';
import 'package:interview_practice/features/practice/presentation/cubit/interview_history_cubit.dart';
import 'package:interview_practice/features/practice/presentation/widgets/hub_sections.dart';
import 'package:interview_practice/features/practice/presentation/widgets/interview_progress_widgets.dart';

/// "Interview progress": the next step, recent scores and every interview.
class InterviewHistoryScreen extends StatelessWidget {
  const InterviewHistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppPalette.surface,
      body: SafeArea(
        child: Column(
          children: [
            SizedBox(
              height: 56.dsp,
              child: Row(
                children: [
                  SizedBox(width: 4.dsp),
                  IconButton(
                    tooltip:
                        MaterialLocalizations.of(context).backButtonTooltip,
                    onPressed: () => context.canPop()
                        ? context.pop()
                        : const RootRoute().go(context),
                    icon: Icon(
                      Icons.arrow_back,
                      size: 20.dsp,
                      color: AppPalette.onSurface,
                    ),
                  ),
                  SizedBox(width: 4.dsp),
                  Expanded(
                    child: Text(
                      Strings.interviewHistoryTitle.i18n,
                      style:
                          AppText.sans(18, height: 26, weight: FontWeight.w600),
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: BlocBuilder<InterviewHistoryCubit, InterviewHistoryState>(
                builder: (context, state) => switch (state) {
                  InterviewHistoryLoading() =>
                    const Center(child: CircularProgressIndicator()),
                  InterviewHistoryLoaded(:final history) => ListView(
                      padding:
                          EdgeInsets.fromLTRB(16.dsp, 8.dsp, 16.dsp, 32.dsp),
                      children: [
                        if (history.attempts.isEmpty)
                          HubEmpty(Strings.interviewHistoryEmpty.i18n)
                        else ...[
                          if (history.suggestion case final suggestion?) ...[
                            InterviewSuggestionCard(suggestion: suggestion),
                            SizedBox(height: 16.dsp),
                          ],
                          InterviewTrendChart(attempts: history.attempts),
                          SizedBox(height: 24.dsp),
                          HubSectionTitle(
                            Strings.interviewHistoryAttempts.i18n,
                          ),
                          for (final attempt in history.attempts)
                            InterviewAttemptRow(
                              attempt: attempt,
                              onTap: () =>
                                  ResultRoute(sessionId: attempt.sessionId)
                                      .push<void>(context),
                            ),
                        ],
                      ],
                    ),
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
