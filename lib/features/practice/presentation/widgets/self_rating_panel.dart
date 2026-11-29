// Package imports:
import 'package:material_ui/material_ui.dart';

// Project imports:
import 'package:interview_practice/core/app/colors/app_palette.dart';
import 'package:interview_practice/core/app/languages/data/localization.dart';
import 'package:interview_practice/core/app/themes/data/app_text.dart';
import 'package:interview_practice/core/utils/sizer/design_size.dart';
import 'package:interview_practice/features/practice/domain/usecase/score_session.dart';

/// Self-explain question: reveal the key points, then grade your own answer
/// ([SelfRating.pass] / [SelfRating.fail]). Optional; unrated stays unscored.
class SelfRatingPanel extends StatelessWidget {
  final List<String> keyPoints;
  final String? rating;
  final ValueChanged<String> onRate;

  const SelfRatingPanel({
    super.key,
    required this.keyPoints,
    required this.rating,
    required this.onRate,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppPalette.surfaceLow,
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8.dsp),
        side: const BorderSide(color: AppPalette.surfaceHigh),
      ),
      child: Theme(
        data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
        child: ExpansionTile(
          // Already graded: keep the points visible when coming back.
          initiallyExpanded: rating != null,
          iconColor: AppPalette.purple,
          collapsedIconColor: AppPalette.onSurfaceVariant,
          tilePadding: EdgeInsets.symmetric(horizontal: 12.dsp),
          childrenPadding: EdgeInsets.fromLTRB(12.dsp, 0, 12.dsp, 12.dsp),
          expandedCrossAxisAlignment: CrossAxisAlignment.stretch,
          title: Text(
            Strings.selfRateShowPoints.i18n,
            style: AppText.sans(14, height: 20, weight: FontWeight.w600),
          ),
          children: [
            for (final point in keyPoints)
              Padding(
                padding: EdgeInsets.only(bottom: 6.dsp),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: EdgeInsets.only(top: 6.dsp, right: 8.dsp),
                      child: Icon(
                        Icons.circle,
                        size: 6.dsp,
                        color: AppPalette.purple,
                      ),
                    ),
                    Expanded(
                      child: Text(
                        point,
                        style: AppText.sans(13, height: 18),
                      ),
                    ),
                  ],
                ),
              ),
            SizedBox(height: 8.dsp),
            Text(
              Strings.selfRateQuestion.i18n,
              style: AppText.sans(
                12,
                height: 16,
                color: AppPalette.onSurfaceVariant,
              ),
            ),
            SizedBox(height: 8.dsp),
            Row(
              children: [
                Expanded(
                  child: _RateButton(
                    label: Strings.selfRatePass.i18n,
                    icon: Icons.check_circle_outline,
                    color: AppPalette.teal,
                    selected: rating == SelfRating.pass,
                    onTap: () => onRate(SelfRating.pass),
                  ),
                ),
                SizedBox(width: 8.dsp),
                Expanded(
                  child: _RateButton(
                    label: Strings.selfRateFail.i18n,
                    icon: Icons.cancel_outlined,
                    color: AppPalette.error,
                    selected: rating == SelfRating.fail,
                    onTap: () => onRate(SelfRating.fail),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _RateButton extends StatelessWidget {
  final String label;
  final IconData icon;
  final Color color;
  final bool selected;
  final VoidCallback onTap;

  const _RateButton({
    required this.label,
    required this.icon,
    required this.color,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(8.dsp);
    return Material(
      color: selected ? color.withValues(alpha: 0.18) : Colors.transparent,
      shape: RoundedRectangleBorder(
        borderRadius: radius,
        side: BorderSide(color: selected ? color : AppPalette.surfaceHigh),
      ),
      child: InkWell(
        borderRadius: radius,
        onTap: onTap,
        child: Padding(
          padding: EdgeInsets.symmetric(vertical: 10.dsp),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, size: 18.dsp, color: color),
              SizedBox(width: 6.dsp),
              Flexible(
                child: Text(
                  label,
                  style: AppText.sans(
                    13,
                    weight: FontWeight.w600,
                    color: selected ? color : AppPalette.onSurface,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
