// Package imports:
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

// Project imports:
import 'package:hirebound/core/app/colors/app_palette.dart';
import 'package:hirebound/core/app/languages/data/localization.dart';
import 'package:hirebound/core/app/themes/data/app_text.dart';
import 'package:hirebound/core/navigator/app_router.dart';
import 'package:hirebound/core/utils/sizer/design_size.dart';
import 'package:hirebound/features/ads/presentation/widgets/ad_banner.dart';
import 'package:hirebound/features/content/domain/entities/content_catalog.dart';
import 'package:hirebound/features/practice/presentation/cubit/result_cubit.dart';
import 'package:hirebound/features/practice/presentation/widgets/interview_verdict_card.dart';
import 'package:hirebound/features/practice/presentation/widgets/result_actions.dart';
import 'package:hirebound/features/practice/presentation/widgets/result_header.dart';
import 'package:hirebound/features/practice/presentation/widgets/result_overview_card.dart';
import 'package:hirebound/features/practice/presentation/widgets/result_review_section.dart';
import 'package:hirebound/features/practice/presentation/widgets/result_topic_breakdown.dart';

/// "Kết quả bài luyện - Chi tiết câu sai".
class ResultScreen extends StatelessWidget {
  const ResultScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppPalette.surface,
      body: BlocBuilder<ResultCubit, ResultState>(
        builder: (context, state) {
          final loaded = state is ResultLoaded ? state : null;
          // Edge-to-edge: keep the list and the ad above the system
          // navigation bar (the top bar handles the status bar itself).
          return SafeArea(
            top: false,
            child: Column(
              children: [
                ResultHeader(
                  onBack: () => _back(context),
                  bundle: loaded?.bundle,
                ),
                Expanded(
                  child: switch (state) {
                    ResultLoading() =>
                      const Center(child: CircularProgressIndicator()),
                    ResultNotFound() => Center(
                        child: Padding(
                          padding: EdgeInsets.all(24.dsp),
                          child: Text(
                            Strings.resultNotFound.i18n,
                            textAlign: TextAlign.center,
                            style: AppText.sans(
                              13,
                              height: 18,
                              color: AppPalette.onSurfaceVariant,
                            ),
                          ),
                        ),
                      ),
                    ResultLoaded() => _Body(state: state),
                  },
                ),
                const AdBanner(),
              ],
            ),
          );
        },
      ),
    );
  }

  static void _back(BuildContext context) {
    if (context.canPop()) {
      context.pop();
    } else {
      const RootRoute().go(context);
    }
  }
}

class _Body extends StatelessWidget {
  final ResultLoaded state;

  const _Body({required this.state});

  @override
  Widget build(BuildContext context) {
    final bundle = state.bundle;
    final result = bundle.result;
    final mistakes = result.mistakes;
    final setId = bundle.set.id;

    return ListView(
      padding: EdgeInsets.fromLTRB(16.dsp, 16.dsp, 16.dsp, 32.dsp),
      children: [
        if (ContentCatalog.isFullInterviewSet(setId)) ...[
          InterviewVerdictCard(bundle: bundle),
          SizedBox(height: 16.dsp),
        ],
        ResultOverviewCard(bundle: bundle),
        SizedBox(height: 16.dsp),
        ResultTopicBreakdown(bundle: bundle),
        SizedBox(height: 24.dsp),
        ResultActions(
          mistakeCount: mistakes.length,
          onReviewMistakes: () => PracticeRoute(
            setId: bundle.set.id,
            only: mistakes.map((m) => m.questionId).join(','),
          ).pushReplacement(context),
          onExplore: () => const RootRoute().go(context),
          // Interview pools hold far more than one run: retry the same
          // questions rather than the whole pool.
          onRetrySet: () => PracticeRoute(
            setId: setId,
            only: ContentCatalog.isInterviewSet(setId)
                ? result.items.map((item) => item.questionId).join(',')
                : null,
          ).pushReplacement(context),
        ),
        SizedBox(height: 24.dsp),
        ResultReviewSection(
          bundle: bundle,
          checkedPoints: state.checkedPoints,
          onToggleKeyPoint: context.read<ResultCubit>().toggleKeyPoint,
        ),
      ],
    );
  }
}
