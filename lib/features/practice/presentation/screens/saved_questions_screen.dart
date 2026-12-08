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
import 'package:interview_practice/features/catalog/presentation/widgets/track_icon_box.dart';
import 'package:interview_practice/features/content/domain/entities/content_catalog.dart';
import 'package:interview_practice/features/content/domain/entities/question.dart';
import 'package:interview_practice/features/content/presentation/extensions/localized_text_extension.dart';
import 'package:interview_practice/features/content/presentation/extensions/question_level_label.dart';
import 'package:interview_practice/features/practice/domain/entities/saved_questions.dart';
import 'package:interview_practice/features/practice/presentation/cubit/saved_questions_cubit.dart';
import 'package:interview_practice/features/practice/presentation/widgets/hub_sections.dart';

/// Every saved question by track: practise a track's questions or remove a
/// question from the list.
class SavedQuestionsScreen extends StatelessWidget {
  const SavedQuestionsScreen({super.key});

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
                      Strings.savedQuestionsTitle.i18n,
                      style:
                          AppText.sans(18, height: 26, weight: FontWeight.w600),
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: BlocBuilder<SavedQuestionsCubit, SavedQuestionsState>(
                builder: (context, state) => switch (state) {
                  SavedQuestionsLoading() =>
                    const Center(child: CircularProgressIndicator()),
                  SavedQuestionsLoaded(:final saved) => ListView(
                      padding:
                          EdgeInsets.fromLTRB(16.dsp, 8.dsp, 16.dsp, 32.dsp),
                      children: [
                        if (saved.isEmpty)
                          HubEmpty(Strings.savedQuestionsEmpty.i18n)
                        else
                          for (final group in saved.groups) ...[
                            _GroupHeader(group: group),
                            for (final question in group.questions)
                              _QuestionTile(
                                question: question,
                                onRemove: () => context
                                    .read<SavedQuestionsCubit>()
                                    .remove(question.id),
                              ),
                            SizedBox(height: 16.dsp),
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

/// Track name, count and "Practise N".
class _GroupHeader extends StatelessWidget {
  final SavedQuestionGroup group;

  const _GroupHeader({required this.group});

  @override
  Widget build(BuildContext context) {
    final ids = group.practiceIds;
    return Padding(
      padding: EdgeInsets.only(bottom: 8.dsp),
      child: Row(
        children: [
          TrackIconBox(trackId: group.track.id, size: 32),
          SizedBox(width: 10.dsp),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  group.track.name.text,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppText.sans(15, height: 22, weight: FontWeight.w600),
                ),
                Text(
                  Strings.savedQuestionsCount.i18n
                      .fill([group.questions.length]),
                  style: AppText.sans(
                    12,
                    height: 16,
                    color: AppPalette.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
          FilledButton.icon(
            style: FilledButton.styleFrom(
              backgroundColor: AppPalette.primaryStrong,
              foregroundColor: AppPalette.onPrimaryStrong,
              padding: EdgeInsets.symmetric(horizontal: 12.dsp),
              minimumSize: Size(0, 36.dsp),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8.dsp),
              ),
            ),
            onPressed: () => PracticeRoute(
              setId: ContentCatalog.trackPoolSetId(group.track.id),
              only: ids.join(','),
            ).push<void>(context),
            icon: Icon(Icons.play_arrow_rounded, size: 18.dsp),
            label: Text(
              Strings.savedQuestionsPractice.i18n.fill([ids.length]),
              style: AppText.sans(
                13,
                height: 18,
                weight: FontWeight.w600,
                color: AppPalette.onPrimaryStrong,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// One saved question: prompt, level, and a filled bookmark to unsave it.
class _QuestionTile extends StatelessWidget {
  final Question question;
  final VoidCallback onRemove;

  const _QuestionTile({required this.question, required this.onRemove});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(bottom: 8.dsp),
      padding: EdgeInsets.fromLTRB(12.dsp, 10.dsp, 4.dsp, 10.dsp),
      decoration: BoxDecoration(
        color: AppPalette.surfaceContainer,
        borderRadius: BorderRadius.circular(8.dsp),
        border: Border.all(color: AppPalette.surfaceHigh),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  question.prompt.text,
                  maxLines: 3,
                  overflow: TextOverflow.ellipsis,
                  style: AppText.sans(14, height: 20),
                ),
                SizedBox(height: 4.dsp),
                Text(
                  question.level.label,
                  style: AppText.mono(
                    10,
                    height: 14,
                    color: AppPalette.teal,
                  ),
                ),
              ],
            ),
          ),
          IconButton(
            tooltip: Strings.practiceUnsaveQuestion.i18n,
            onPressed: onRemove,
            icon: Icon(
              Icons.bookmark_rounded,
              size: 22.dsp,
              color: AppPalette.primary,
            ),
          ),
        ],
      ),
    );
  }
}
