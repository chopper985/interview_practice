// Package imports:
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

// Project imports:
import 'package:hirebound/core/app/colors/app_palette.dart';
import 'package:hirebound/core/app/languages/data/localization.dart';
import 'package:hirebound/core/app/themes/data/app_text.dart';
import 'package:hirebound/core/navigator/app_router.dart';
import 'package:hirebound/core/utils/sizer/design_size.dart';
import 'package:hirebound/features/ads/presentation/widgets/ad_banner.dart';
import 'package:hirebound/features/catalog/presentation/widgets/learner_tab_header.dart';
import 'package:hirebound/features/content/domain/entities/content_catalog.dart';
import 'package:hirebound/features/content/presentation/widgets/content_issue_view.dart';
import 'package:hirebound/features/practice/domain/usecase/get_review_queue.dart';
import 'package:hirebound/features/practice/presentation/cubit/practice_hub_cubit.dart';
import 'package:hirebound/features/practice/domain/entities/practice_hub.dart';
import 'package:hirebound/features/practice/presentation/widgets/hub_sections.dart';
import 'package:hirebound/features/practice/presentation/widgets/quick_practice_sheet.dart';

/// Practice tab: mistakes to review, quick practice and history.
class PracticeHubScreen extends StatelessWidget {
  /// Saved-question tracks listed on the tab; the rest are on "See all".
  static const int savedGroupsShown = 3;

  /// Quick practices listed on the tab; the rest open in a search sheet.
  static const int quickShown = 5;

  const PracticeHubScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocBuilder<PracticeHubCubit, PracticeHubState>(
        builder: (context, state) => switch (state) {
          PracticeHubLoading() => const Center(
              child: CircularProgressIndicator(color: AppPalette.primary),
            ),
          PracticeHubInvalidContent(:final issues) => SafeArea(
              child: ContentIssueView(
                issues: issues,
                onRetry: context.read<PracticeHubCubit>().load,
              ),
            ),
          PracticeHubLoaded() => _Body(state: state),
        },
      ),
    );
  }
}

class _Body extends StatelessWidget {
  final PracticeHubLoaded state;

  const _Body({required this.state});

  @override
  Widget build(BuildContext context) {
    final hub = state.hub;
    return Column(
      children: [
        LearnerTabHeader(
          learner: state.learner,
          title: Strings.practice.i18n,
          subtitle: state.review.dueCount > 0
              ? Strings.reviewDueCount.i18n.fill([state.review.dueCount])
              : Strings.hubSessionCount.i18n.fill([hub.sessionCount]),
        ),
        Expanded(
          child: ListView(
            padding: EdgeInsets.fromLTRB(16.dsp, 16.dsp, 16.dsp, 24.dsp),
            children: [
              HubStats(hub: hub),
              SizedBox(height: 24.dsp),
              HubSectionTitle(Strings.reviewTitle.i18n),
              Padding(
                padding: EdgeInsets.only(bottom: 8.dsp),
                child: Text(
                  Strings.reviewHint.i18n,
                  style: AppText.sans(
                    11,
                    height: 14,
                    color: AppPalette.onSurfaceVariant,
                  ),
                ),
              ),
              if (state.review.due.isEmpty)
                HubEmpty(
                  state.review.upcoming > 0
                      ? Strings.reviewNothingDue.i18n
                          .fill([state.review.upcoming])
                      : Strings.reviewEmpty.i18n,
                )
              else
                for (final group in state.review.due)
                  ReviewRow(
                    group: group,
                    onTap: () => PracticeRoute(
                      setId: ContentCatalog.trackPoolSetId(group.track.id),
                      only: group.questionIds
                          .take(GetReviewQueue.sessionSize)
                          .join(','),
                    ).push<void>(context),
                  ),
              SizedBox(height: 24.dsp),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: HubSectionTitle(Strings.savedQuestionsTitle.i18n),
                  ),
                  if (!state.saved.isEmpty)
                    TextButton(
                      onPressed: () =>
                          const SavedQuestionsRoute().push<void>(context),
                      child: Text(
                        Strings.savedQuestionsSeeAll.i18n
                            .fill([state.saved.total]),
                        style: AppText.sans(
                          12,
                          height: 16,
                          weight: FontWeight.w600,
                          color: AppPalette.primary,
                        ),
                      ),
                    ),
                ],
              ),
              if (state.saved.isEmpty)
                HubEmpty(Strings.savedQuestionsEmpty.i18n)
              else
                for (final group in state.saved.groups
                    .take(PracticeHubScreen.savedGroupsShown))
                  SavedQuestionRow(
                    group: group,
                    onTap: () => PracticeRoute(
                      setId: ContentCatalog.trackPoolSetId(group.track.id),
                      only: group.practiceIds.join(','),
                    ).push<void>(context),
                  ),
              if (hub.quickPractices.isNotEmpty) ...[
                SizedBox(height: 24.dsp),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: HubSectionTitle(Strings.hubQuickTitle.i18n),
                    ),
                    if (hub.quickPractices.length >
                        PracticeHubScreen.quickShown)
                      TextButton(
                        onPressed: () async {
                          final picked = await QuickPracticeSheet.show(
                            context,
                            hub.quickPractices,
                          );
                          if (picked != null && context.mounted) {
                            _startQuick(context, picked);
                          }
                        },
                        child: Text(
                          Strings.seeAll.i18n,
                          style: AppText.sans(
                            12,
                            height: 16,
                            weight: FontWeight.w600,
                            color: AppPalette.primary,
                          ),
                        ),
                      ),
                  ],
                ),
                for (final practice
                    in hub.quickPractices.take(PracticeHubScreen.quickShown))
                  QuickPracticeRow(
                    practice: practice,
                    onTap: () => _startQuick(context, practice),
                  ),
              ],
              SizedBox(height: 24.dsp),
              HubSectionTitle(Strings.interviewHistoryTitle.i18n),
              HubRow(
                trackId: '',
                leading: Container(
                  width: 36.dsp,
                  height: 36.dsp,
                  decoration: BoxDecoration(
                    color: AppPalette.primaryContainer,
                    borderRadius: BorderRadius.circular(8.dsp),
                  ),
                  child: Icon(
                    Icons.insights_rounded,
                    size: 20.dsp,
                    color: AppPalette.primary,
                  ),
                ),
                title: Strings.interviewHistoryTitle.i18n,
                subtitle: Strings.interviewHistoryHubSubtitle.i18n,
                onTap: () => const InterviewHistoryRoute().push<void>(context),
                trailing: Icon(
                  Icons.chevron_right_rounded,
                  size: 24.dsp,
                  color: AppPalette.onSurfaceVariant,
                ),
              ),
              SizedBox(height: 16.dsp),
              HubSectionTitle(Strings.hubHistoryTitle.i18n),
              if (hub.history.isEmpty)
                HubEmpty(Strings.hubHistoryEmpty.i18n)
              else
                for (final entry in hub.history)
                  HistoryRow(
                    entry: entry,
                    onTap: () => ResultRoute(sessionId: entry.result.sessionId)
                        .push<void>(context),
                  ),
            ],
          ),
        ),
        const AdBanner(),
      ],
    );
  }
}

void _startQuick(BuildContext context, QuickPractice practice) {
  PracticeRoute(
    setId: practice.set.id,
    only: practice.pickQuestions()?.join(','),
  ).push<void>(context);
}
