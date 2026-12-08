// Package imports:
import 'package:material_ui/material_ui.dart';

// Project imports:
import 'package:interview_practice/features/content/presentation/extensions/localized_text_extension.dart';
import 'package:interview_practice/features/practice/domain/entities/practice_bundle.dart';
import 'package:interview_practice/features/practice/presentation/widgets/session_top_bar.dart';

/// Top bar while answering: close, track logo, set title, track · level.
class PracticeHeader extends StatelessWidget {
  final PracticeBundle bundle;
  final VoidCallback onClose;

  const PracticeHeader({
    super.key,
    required this.bundle,
    required this.onClose,
  });

  @override
  Widget build(BuildContext context) {
    return SessionTopBar(
      leadingIcon: Icons.close_rounded,
      leadingTooltip: MaterialLocalizations.of(context).closeButtonTooltip,
      onLeading: onClose,
      trackId: bundle.track.id,
      title: bundle.set.title.text,
      subtitle: SessionTopBar.subtitleOf(bundle.track, bundle.questions),
    );
  }
}
