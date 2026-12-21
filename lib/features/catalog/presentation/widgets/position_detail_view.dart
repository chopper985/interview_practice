// Package imports:
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

// Project imports:
import 'package:hirebound/core/app/colors/app_palette.dart';
import 'package:hirebound/core/app/languages/data/localization.dart';
import 'package:hirebound/core/app/themes/data/app_text.dart';
import 'package:hirebound/core/navigator/app_router.dart';
import 'package:hirebound/core/utils/sizer/design_size.dart';
import 'package:hirebound/core/utils/widgets/app_badge.dart';
import 'package:hirebound/core/utils/widgets/app_progress_bar.dart';
import 'package:hirebound/features/catalog/domain/entities/position_detail.dart';
import 'package:hirebound/features/catalog/presentation/cubit/position_detail_cubit.dart';
import 'package:hirebound/features/catalog/presentation/widgets/roadmap_stages_section.dart';
import 'package:hirebound/features/catalog/presentation/widgets/addon_picker_sheet.dart';
import 'package:hirebound/features/catalog/presentation/widgets/position_icon_box.dart';
import 'package:hirebound/features/catalog/presentation/widgets/track_icon_box.dart';
import 'package:hirebound/features/catalog/presentation/widgets/track_style.dart';
import 'package:hirebound/features/content/domain/entities/content_catalog.dart';
import 'package:hirebound/features/content/domain/entities/question.dart';
import 'package:hirebound/features/content/presentation/extensions/localized_text_extension.dart';
import 'package:hirebound/features/content/presentation/extensions/question_level_label.dart';
import 'package:hirebound/features/practice/presentation/widgets/mock_interview_card.dart';

/// A position roadmap: overall progress, the mixed mock test and each track.
class PositionDetailView extends StatelessWidget {
  final Widget top;

  const PositionDetailView({super.key, required this.top});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<PositionDetailCubit, PositionDetailState>(
      builder: (context, state) => switch (state) {
        PositionDetailLoading() => const Center(
            child: CircularProgressIndicator(color: AppPalette.primary),
          ),
        PositionDetailNotFound() => Padding(
            padding: EdgeInsets.all(12.dsp),
            child: Column(
              children: [
                top,
                Expanded(
                  child: Center(
                    child: Text(
                      Strings.trackNotFound.i18n,
                      style: AppText.sans(14, height: 20),
                    ),
                  ),
                ),
              ],
            ),
          ),
        PositionDetailLoaded(:final detail) => _Body(detail: detail, top: top),
      },
    );
  }
}

class _Body extends StatelessWidget {
  final PositionDetail detail;
  final Widget top;

  const _Body({required this.detail, required this.top});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        AppProgressBar(
          value: detail.ratio,
          trackColor: Colors.transparent,
          gradient: AppPalette.progressGradient,
        ),
        Expanded(
          child: ListView(
            padding: EdgeInsets.fromLTRB(16.dsp, 12.dsp, 16.dsp, 32.dsp),
            children: [
              top,
              SizedBox(height: 12.dsp),
              _Hero(detail: detail),
              if (detail.stages.isNotEmpty) ...[
                SizedBox(height: 24.dsp),
                RoadmapStagesSection(
                  stages: detail.stages,
                  onStart: (lesson) => PracticeRoute(
                    setId: lesson.setId,
                    only: lesson.questionIds.join(','),
                  ).push<void>(context),
                ),
                SizedBox(height: 24.dsp),
                Text(
                  Strings.roadmapMoreTitle.i18n,
                  style: AppText.sans(16, height: 22, weight: FontWeight.w600),
                ),
              ],
              if (detail.interviewQuestionIds.isNotEmpty) ...[
                SizedBox(height: 16.dsp),
                MockInterviewCard(
                  full: true,
                  setId: detail.interviewSetId,
                  candidateIds: detail.interviewQuestionIds,
                  questionCount: ContentCatalog.fullInterviewQuestions,
                  durationMinutes: ContentCatalog.fullInterviewMinutes,
                  targetLevel: detail.level,
                ),
              ],
              if (detail.mockQuestionIds.isNotEmpty) ...[
                SizedBox(height: 8.dsp),
                _MockCard(detail: detail),
              ],
              SizedBox(height: 24.dsp),
              Text(
                Strings.positionTracks.i18n,
                style: AppText.sans(16, height: 24, weight: FontWeight.w600),
              ),
              SizedBox(height: 12.dsp),
              for (final track in detail.coreTracks)
                _TrackRow(
                  progress: track,
                  level: detail.level,
                  positionId: detail.isCustom ? null : detail.position.id,
                ),
              SizedBox(height: 16.dsp),
              Row(
                children: [
                  Expanded(
                    child: Text(
                      Strings.addonsTitle.i18n,
                      style:
                          AppText.sans(16, height: 24, weight: FontWeight.w600),
                    ),
                  ),
                  TextButton.icon(
                    onPressed: detail.availableAddons.isEmpty
                        ? null
                        : () => _editAddons(context, detail),
                    icon: Icon(Icons.add, size: 18.dsp),
                    label: Text(
                      Strings.addonsEdit.i18n,
                      style: AppText.sans(12, weight: FontWeight.w600),
                    ),
                  ),
                ],
              ),
              if (detail.addons.isEmpty)
                Padding(
                  padding: EdgeInsets.only(bottom: 8.dsp),
                  child: Text(
                    Strings.addonsEmpty.i18n,
                    style: AppText.sans(
                      12,
                      height: 16,
                      color: AppPalette.onSurfaceVariant,
                    ),
                  ),
                ),
              for (final track in detail.addons)
                _TrackRow(progress: track, level: detail.level),
            ],
          ),
        ),
      ],
    );
  }
}

class _Hero extends StatelessWidget {
  final PositionDetail detail;

  const _Hero({required this.detail});

  @override
  Widget build(BuildContext context) {
    final levels = [
      for (final level in QuestionLevel.values)
        if (level.index <= detail.level.index) level.label,
    ].join(' / ');
    return Container(
      padding: EdgeInsets.all(12.dsp),
      decoration: BoxDecoration(
        color: AppPalette.surfaceContainer,
        borderRadius: BorderRadius.circular(12.dsp),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              if (detail.isCustom)
                TrackIconBox(trackId: detail.option.trackIds.first, size: 48)
              else
                PositionIconBox(positionId: detail.position.id, size: 48),
              SizedBox(width: 12.dsp),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      detail.isCustom
                          ? Strings.customRoadmap.i18n
                          : detail.position.name.text,
                      style: AppText.sans(
                        18,
                        height: 24,
                        weight: FontWeight.w700,
                      ),
                    ),
                    Text(
                      detail.option.name.text,
                      style: AppText.sans(
                        12,
                        height: 16,
                        color: AppPalette.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          SizedBox(height: 12.dsp),
          AppBadge(
            label: Strings.trackAudienceLevel.i18n.fill([levels]),
            background: AppPalette.surfaceLowest,
            foreground: AppPalette.onSurface,
          ),
          SizedBox(height: 16.dsp),
          Row(
            children: [
              Expanded(
                child: Text(
                  Strings.overallProgress.i18n,
                  style: AppText.sans(12, height: 16),
                ),
              ),
              Text(
                '${(detail.ratio * 100).round()}% '
                '(${Strings.positionAnswered.i18n.fill([
                      detail.answered,
                      detail.total,
                    ])})',
                style: AppText.mono(11, height: 14, color: AppPalette.primary),
              ),
            ],
          ),
          SizedBox(height: 8.dsp),
          AppProgressBar(
            value: detail.ratio,
            gradient: AppPalette.progressGradient,
          ),
        ],
      ),
    );
  }
}

class _MockCard extends StatelessWidget {
  final PositionDetail detail;

  const _MockCard({required this.detail});

  @override
  Widget build(BuildContext context) => MockInterviewCard(
        setId: detail.mockSetId,
        candidateIds: detail.mockQuestionIds,
        questionCount: ContentCatalog.positionMockQuestions,
        durationMinutes: ContentCatalog.positionMockMinutes,
      );
}

class _TrackRow extends StatelessWidget {
  final PositionTrackProgress progress;
  final QuestionLevel level;

  /// Position whose topics apply, `null` for custom roadmaps and add-ons.
  final String? positionId;

  const _TrackRow({
    required this.progress,
    required this.level,
    this.positionId,
  });

  @override
  Widget build(BuildContext context) {
    final track = progress.track;
    final style = TrackStyle.of(track.id);
    final radius = BorderRadius.circular(8.dsp);
    return Padding(
      padding: EdgeInsets.only(bottom: 8.dsp),
      child: Material(
        color: AppPalette.surfaceContainer,
        shape: RoundedRectangleBorder(
          borderRadius: radius,
          side: const BorderSide(color: AppPalette.surfaceHigh),
        ),
        child: InkWell(
          borderRadius: radius,
          onTap: () => TrackRoadmapRoute(
            trackId: track.id,
            level: level.name,
            role: positionId,
            topics: progress.topicIds?.join(','),
          ).push<void>(context),
          child: Padding(
            padding: EdgeInsets.all(12.dsp),
            child: Row(
              children: [
                TrackIconBox(trackId: track.id),
                SizedBox(width: 12.dsp),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Flexible(
                            child: Text(
                              track.name.text,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: AppText.sans(
                                13,
                                height: 18,
                                weight: FontWeight.w600,
                              ),
                            ),
                          ),
                          SizedBox(width: 6.dsp),
                          AppBadge(
                            label: (progress.isAddon
                                    ? Strings.addonBadge
                                    : progress.isMain
                                        ? Strings.positionMain
                                        : Strings.categoryGeneral)
                                .i18n,
                            background: progress.isAddon
                                ? AppPalette.purpleContainer
                                : progress.isMain
                                    ? AppPalette.primaryContainer
                                    : AppPalette.surfaceHigh,
                            foreground: progress.isAddon
                                ? AppPalette.purple
                                : progress.isMain
                                    ? AppPalette.primary
                                    : AppPalette.onSurfaceVariant,
                          ),
                        ],
                      ),
                      SizedBox(height: 8.dsp),
                      AppProgressBar(
                        value: progress.ratio,
                        color: style.barColor,
                      ),
                      SizedBox(height: 4.dsp),
                      Text(
                        Strings.positionAnswered.i18n
                            .fill([progress.answered, progress.total]),
                        style: AppText.mono(
                          10,
                          height: 14,
                          weight: FontWeight.w400,
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(width: 8.dsp),
                Icon(
                  Icons.chevron_right,
                  size: 20.dsp,
                  color: AppPalette.onSurfaceVariant,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Picks the add-on modules of the roadmap (suggested ones flagged).
Future<void> _editAddons(BuildContext context, PositionDetail detail) async {
  final cubit = context.read<PositionDetailCubit>();
  final selected = await showModalBottomSheet<Set<String>>(
    context: context,
    isScrollControlled: true,
    backgroundColor: AppPalette.surfaceContainer,
    builder: (context) => AddonPickerSheet(
      addons: detail.availableAddons,
      suggested: detail.suggestedAddonIds,
      initial: {for (final addon in detail.addons) addon.track.id},
    ),
  );
  if (selected != null) await cubit.setAddons(selected.toList());
}
