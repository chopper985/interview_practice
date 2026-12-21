// Package imports:
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

// Project imports:
import 'package:hirebound/core/app/languages/data/localization.dart';
import 'package:hirebound/core/navigator/app_router.dart';
import 'package:hirebound/core/utils/sizer/design_size.dart';
import 'package:hirebound/core/utils/widgets/app_toast.dart';
import 'package:hirebound/features/catalog/presentation/cubit/explore_cubit.dart';
import 'package:hirebound/features/catalog/presentation/widgets/compact_roadmap_strip.dart';
import 'package:hirebound/features/catalog/presentation/widgets/continue_practice_card.dart';
import 'package:hirebound/features/catalog/presentation/widgets/daily_challenge_card.dart';
import 'package:hirebound/features/catalog/presentation/widgets/explore_greeting.dart';
import 'package:hirebound/features/catalog/presentation/widgets/learner_tab_header.dart';
import 'package:hirebound/features/catalog/presentation/widgets/roadmap_list_section.dart';
import 'package:hirebound/features/catalog/presentation/widgets/role_technologies_section.dart';
import 'package:hirebound/features/content/presentation/extensions/localized_text_extension.dart';
import 'package:hirebound/features/content/presentation/widgets/content_issue_view.dart';
import 'package:hirebound/features/practice/presentation/helpers/practice_launcher.dart';

class ExploreScreen extends StatelessWidget {
  const ExploreScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocBuilder<ExploreCubit, ExploreState>(
        builder: (context, state) {
          return switch (state) {
            ExploreLoading() =>
              const Center(child: CircularProgressIndicator()),
            ExploreInvalidContent(:final issues) => SafeArea(
                child: ContentIssueView(
                  issues: issues,
                  onRetry: context.read<ExploreCubit>().load,
                ),
              ),
            ExploreLoaded() => _ExploreBody(state: state),
          };
        },
      ),
    );
  }
}

class _ExploreBody extends StatelessWidget {
  final ExploreLoaded state;

  const _ExploreBody({required this.state});

  @override
  Widget build(BuildContext context) {
    final dashboard = state.dashboard;
    final learner = dashboard.learner;
    final continueSession = dashboard.continueSession;
    final continueTrack = continueSession == null
        ? null
        : state.trackById(continueSession.trackId);
    final challenge = dashboard.dailyChallenge;

    return Column(
      children: [
        LearnerTabHeader(
          learner: learner,
          title: Strings.explore.i18n,
          subtitle: switch (learner.daysToInterview) {
            null => Strings.greetingSubtitle.i18n,
            0 => Strings.interviewToday.i18n,
            final days => Strings.interviewInDays.i18n.fill([days]),
          },
        ),
        Expanded(
          // A Column, not a ListView: the page has a dozen blocks and their
          // fractional heights made the lazy list's layout assertion fire
          // while scrolling (sliver_list estimatedMaxScrollOffset).
          child: SingleChildScrollView(
            padding: EdgeInsets.fromLTRB(16.dsp, 4.dsp, 16.dsp, 24.dsp),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                ExploreGreeting(learner: learner),
                if (continueSession != null && continueTrack != null) ...[
                  SizedBox(height: 24.dsp),
                  ContinuePracticeCard(
                    session: continueSession,
                    title: continueTrack.track.name.text,
                    subtitle: continueTrack.track.tagline?.text ?? '',
                    onContinue: () => PracticeRoute(
                      setId: continueSession.setId,
                      sessionId: continueSession.sessionId,
                    ).push<void>(context),
                  ),
                ],
                if (challenge != null) ...[
                  SizedBox(height: 24.dsp),
                  DailyChallengeCard(
                    title: challenge.title,
                    rewardXp: challenge.rewardXp,
                    streakDays: learner.streakDays,
                    onSolve: () =>
                        openPractice(context, setId: challenge.setId),
                  ),
                ],
                SizedBox(height: 24.dsp),
                RoadmapSectionHeader(
                  title: Strings.yourRoadmaps.i18n,
                  subtitle: Strings.exploreMyTracksSubtitle.i18n,
                  onSeeAll: () async {
                    final added =
                        await const RoadmapPickerRoute().push<bool>(context);
                    if ((added ?? false) && context.mounted) {
                      const RoadmapsRoute().go(context);
                    }
                  },
                ),
                SizedBox(height: 12.dsp),
                CompactRoadmapStrip(
                  tracks: state.myTracks,
                  completion: dashboard.trackCompletion,
                  onOpen: (overview) async {
                    await context
                        .read<ExploreCubit>()
                        .openTrack(overview.track.id);
                    if (context.mounted) const RoadmapsRoute().go(context);
                  },
                ),
                if (state.selectedRole case final role?) ...[
                  SizedBox(height: 24.dsp),
                  RoleTechnologiesSection(
                    roles: state.roles,
                    selected: role,
                    onSelectRole: context.read<ExploreCubit>().selectRole,
                    addedTrackIds: state.roadmapTrackIds,
                    allTracks: state.tracks,
                    onAdd: (overview) async {
                      await context
                          .read<ExploreCubit>()
                          .addTrack(overview.track.id);
                      AppToast.success(
                        Strings.exploreRoleAddedMessage.i18n
                            .fill([overview.track.name.text]),
                      );
                    },
                    onTry: (overview) async {
                      final target =
                          await context.read<ExploreCubit>().trialFor(
                                overview.track.id,
                                positionId: role.position.id,
                              );
                      if (!context.mounted) return;
                      if (target == null) {
                        AppToast.info(Strings.comingSoon.i18n);
                        return;
                      }
                      await PracticeRoute(
                        setId: target.setId,
                        only: target.onlyQuestionIds?.join(','),
                      ).push<void>(context);
                    },
                  ),
                ],
              ],
            ),
          ),
        ),
      ],
    );
  }
}
