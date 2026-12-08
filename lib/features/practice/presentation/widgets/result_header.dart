// Package imports:
import 'package:material_ui/material_ui.dart';

// Project imports:
import 'package:interview_practice/core/app/languages/data/localization.dart';
import 'package:interview_practice/features/content/presentation/extensions/localized_text_extension.dart';
import 'package:interview_practice/features/practice/domain/entities/practice_bundle.dart';
import 'package:interview_practice/features/practice/presentation/widgets/session_top_bar.dart';

/// Report header: back, track logo, set title, "Report · track · level" and
/// the score strip. Shows only the report title while [bundle] loads.
class ResultHeader extends StatelessWidget {
  final VoidCallback onBack;
  final ResultBundle? bundle;

  const ResultHeader({super.key, required this.onBack, this.bundle});

  @override
  Widget build(BuildContext context) {
    final loaded = bundle;
    return SessionTopBar(
      leadingIcon: Icons.arrow_back,
      leadingTooltip: MaterialLocalizations.of(context).backButtonTooltip,
      onLeading: onBack,
      trackId: loaded?.track.id,
      title: loaded?.set.title.text ?? Strings.resultTitle.i18n,
      subtitle: loaded == null
          ? ''
          : '${Strings.resultTitle.i18n} · '
              '${SessionTopBar.subtitleOf(loaded.track, loaded.questions.values)}',
      progress: loaded?.result.scoreRatio,
    );
  }
}
