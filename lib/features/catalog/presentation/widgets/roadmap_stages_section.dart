// Package imports:
import 'package:material_ui/material_ui.dart';

// Project imports:
import 'package:hirebound/core/app/colors/app_palette.dart';
import 'package:hirebound/core/app/languages/data/localization.dart';
import 'package:hirebound/core/app/themes/data/app_text.dart';
import 'package:hirebound/core/utils/sizer/design_size.dart';
import 'package:hirebound/features/catalog/domain/entities/roadmap_stage.dart';
import 'package:hirebound/features/content/presentation/extensions/question_level_label.dart';

/// The learning path: one card per level, its lessons as numbered tiles.
/// Locked stages show what is missing to open them.
class RoadmapStagesSection extends StatelessWidget {
  static const int lessonsPerRow = 4;

  final List<RoadmapStage> stages;
  final ValueChanged<RoadmapLesson> onStart;

  const RoadmapStagesSection({
    super.key,
    required this.stages,
    required this.onStart,
  });

  @override
  Widget build(BuildContext context) {
    // The next lesson: first unfinished one of the open stages.
    RoadmapLesson? next;
    for (final stage in stages) {
      if (!stage.unlocked) break;
      next ??= stage.lessons.where((lesson) => !lesson.isCompleted).firstOrNull;
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          Strings.roadmapPathTitle.i18n,
          style: AppText.sans(16, height: 22, weight: FontWeight.w600),
        ),
        SizedBox(height: 2.dsp),
        Text(
          Strings.roadmapPathHint.i18n
              .fill([(RoadmapStage.passRatio * 100).round()]),
          style: AppText.sans(
            11,
            height: 16,
            color: AppPalette.onSurfaceVariant,
          ),
        ),
        for (final (index, stage) in stages.indexed) ...[
          SizedBox(height: 12.dsp),
          _StageCard(
            number: index + 1,
            stage: stage,
            previous: index == 0 ? null : stages[index - 1],
            next: next,
            onStart: onStart,
          ),
        ],
      ],
    );
  }
}

class _StageCard extends StatelessWidget {
  final int number;
  final RoadmapStage stage;
  final RoadmapStage? previous;
  final RoadmapLesson? next;
  final ValueChanged<RoadmapLesson> onStart;

  const _StageCard({
    required this.number,
    required this.stage,
    required this.previous,
    required this.next,
    required this.onStart,
  });

  @override
  Widget build(BuildContext context) {
    final locked = !stage.unlocked;
    return Opacity(
      opacity: locked ? 0.6 : 1,
      child: Container(
        padding: EdgeInsets.all(12.dsp),
        decoration: BoxDecoration(
          color: AppPalette.surfaceContainer,
          borderRadius: BorderRadius.circular(8.dsp),
          border: Border.all(
            color: stage.unlocked && !stage.passed
                ? AppPalette.primaryStrong.withValues(alpha: 0.5)
                : AppPalette.surfaceHigh,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                _StageBadge(number: number, stage: stage),
                SizedBox(width: 10.dsp),
                Expanded(
                  child: Text(
                    stage.level.label,
                    style: AppText.sans(
                      14,
                      height: 20,
                      weight: FontWeight.w600,
                    ),
                  ),
                ),
                Text(
                  stage.passed
                      ? Strings.roadmapStagePassed.i18n
                      : Strings.roadmapStageProgress.i18n
                          .fill([stage.correct, stage.total]),
                  style: AppText.mono(
                    10,
                    height: 14,
                    color: stage.passed
                        ? AppPalette.primary
                        : AppPalette.onSurfaceVariant,
                  ),
                ),
              ],
            ),
            SizedBox(height: 8.dsp),
            ClipRRect(
              borderRadius: BorderRadius.circular(2.dsp),
              child: LinearProgressIndicator(
                value: stage.correctRatio,
                minHeight: 4.dsp,
                backgroundColor: AppPalette.surfaceHigh,
                color: AppPalette.primaryStrong,
              ),
            ),
            if (locked)
              Padding(
                padding: EdgeInsets.only(top: 8.dsp),
                child: Row(
                  children: [
                    Icon(
                      Icons.lock_outline,
                      size: 14.dsp,
                      color: AppPalette.onSurfaceVariant,
                    ),
                    SizedBox(width: 6.dsp),
                    Expanded(
                      child: Text(
                        Strings.roadmapStageLocked.i18n
                            .fill([previous?.correctToPass ?? 0]),
                        style: AppText.sans(
                          11,
                          height: 16,
                          color: AppPalette.onSurfaceVariant,
                        ),
                      ),
                    ),
                  ],
                ),
              )
            else ...[
              SizedBox(height: 12.dsp),
              GridView.count(
                crossAxisCount: RoadmapStagesSection.lessonsPerRow,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                padding: EdgeInsets.zero,
                mainAxisSpacing: 8.dsp,
                crossAxisSpacing: 8.dsp,
                childAspectRatio: 1.1,
                children: [
                  for (final (index, lesson) in stage.lessons.indexed)
                    _LessonTile(
                      number: index + 1,
                      lesson: lesson,
                      isNext: identical(lesson, next),
                      onTap: () => onStart(lesson),
                    ),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _StageBadge extends StatelessWidget {
  final int number;
  final RoadmapStage stage;

  const _StageBadge({required this.number, required this.stage});

  @override
  Widget build(BuildContext context) {
    final passed = stage.passed;
    return Container(
      width: 24.dsp,
      height: 24.dsp,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: passed ? AppPalette.primaryStrong : AppPalette.surfaceHigh,
      ),
      child: !stage.unlocked
          ? Icon(
              Icons.lock,
              size: 12.dsp,
              color: AppPalette.onSurfaceVariant,
            )
          : passed
              ? Icon(
                  Icons.check,
                  size: 14.dsp,
                  color: AppPalette.onPrimaryStrong,
                )
              : Text(
                  '$number',
                  style: AppText.mono(
                    11,
                    height: 14,
                    color: AppPalette.onSurface,
                  ),
                ),
    );
  }
}

class _LessonTile extends StatelessWidget {
  final int number;
  final RoadmapLesson lesson;
  final bool isNext;
  final VoidCallback onTap;

  const _LessonTile({
    required this.number,
    required this.lesson,
    required this.isNext,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final done = lesson.isCompleted;
    final radius = BorderRadius.circular(8.dsp);
    return Material(
      color: isNext
          ? AppPalette.primaryStrong
          : done
              ? AppPalette.primaryContainer
              : AppPalette.surfaceLow,
      borderRadius: radius,
      child: InkWell(
        onTap: onTap,
        borderRadius: radius,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              isNext
                  ? Icons.play_arrow_rounded
                  : done
                      ? Icons.check_rounded
                      : Icons.circle_outlined,
              size: 16.dsp,
              color: isNext
                  ? AppPalette.onPrimaryStrong
                  : done
                      ? AppPalette.primary
                      : AppPalette.onSurfaceVariant,
            ),
            SizedBox(height: 2.dsp),
            Text(
              Strings.roadmapLesson.i18n.fill([number]),
              style: AppText.mono(
                10,
                height: 14,
                color:
                    isNext ? AppPalette.onPrimaryStrong : AppPalette.onSurface,
              ),
            ),
            Text(
              done
                  ? '${lesson.correct}/${lesson.total}'
                  : '${lesson.answered}/${lesson.total}',
              style: AppText.mono(
                9,
                height: 12,
                weight: FontWeight.w500,
                color: isNext
                    ? AppPalette.onPrimaryStrong
                    : AppPalette.onSurfaceVariant,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
