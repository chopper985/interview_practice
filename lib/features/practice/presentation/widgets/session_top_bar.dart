// Package imports:
import 'package:material_ui/material_ui.dart';

// Project imports:
import 'package:interview_practice/core/app/colors/app_palette.dart';
import 'package:interview_practice/core/app/themes/data/app_text.dart';
import 'package:interview_practice/core/utils/sizer/design_size.dart';
import 'package:interview_practice/core/utils/widgets/app_progress_bar.dart';
import 'package:interview_practice/features/catalog/presentation/widgets/track_icon_box.dart';
import 'package:interview_practice/features/content/domain/entities/question.dart';
import 'package:interview_practice/features/content/domain/entities/track.dart';
import 'package:interview_practice/features/content/presentation/extensions/localized_text_extension.dart';
import 'package:interview_practice/features/content/presentation/extensions/question_level_label.dart';

/// Top bar of a practice session and its report: leading action, the
/// track's logo, the set title and a subtitle (track · level), with an
/// optional progress strip underneath.
class SessionTopBar extends StatelessWidget {
  final IconData leadingIcon;
  final String leadingTooltip;
  final VoidCallback onLeading;
  /// Track whose logo is shown; `null` hides it (e.g. while loading).
  final String? trackId;
  final String title;
  final String subtitle;

  /// Fill of the bottom strip; hidden when null.
  final double? progress;

  const SessionTopBar({
    super.key,
    required this.leadingIcon,
    required this.leadingTooltip,
    required this.onLeading,
    this.trackId,
    required this.title,
    required this.subtitle,
    this.progress,
  });

  /// "Flutter · Junior": the track and the hardest level of [questions].
  static String subtitleOf(Track track, Iterable<Question> questions) {
    var level = QuestionLevel.fresher;
    for (final question in questions) {
      if (question.level.index > level.index) level = question.level;
    }
    return '${track.name.text} · ${level.label}';
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppPalette.surfaceLowest.withValues(alpha: 0.8),
        boxShadow: [
          BoxShadow(
            color: const Color(0x40000000),
            blurRadius: 8.dsp,
            offset: Offset(0, 1.dsp),
          ),
        ],
      ),
      child: SafeArea(
        bottom: false,
        child: Column(
          children: [
            ConstrainedBox(
              constraints: BoxConstraints(minHeight: 64.dsp),
              child: Padding(
                padding: EdgeInsets.fromLTRB(4.dsp, 8.dsp, 16.dsp, 8.dsp),
                child: Row(
                  children: [
                    IconButton(
                      onPressed: onLeading,
                      tooltip: leadingTooltip,
                      icon: Icon(
                        leadingIcon,
                        size: 24.dsp,
                        color: AppPalette.onSurface,
                      ),
                    ),
                    SizedBox(width: 4.dsp),
                    if (trackId case final id?) ...[
                      TrackIconBox(trackId: id, size: 36),
                      SizedBox(width: 12.dsp),
                    ],
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            title,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: AppText.sans(
                              16,
                              height: 22,
                              weight: FontWeight.w700,
                            ),
                          ),
                          SizedBox(height: 2.dsp),
                          Text(
                            subtitle,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: AppText.mono(
                              11,
                              height: 16,
                              weight: FontWeight.w500,
                              color: AppPalette.teal,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            if (progress != null)
              AppProgressBar(
                value: progress!,
                height: 4,
                color: AppPalette.primaryStrong,
              ),
          ],
        ),
      ),
    );
  }
}
