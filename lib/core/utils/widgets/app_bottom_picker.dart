// Package imports:
import 'package:bottom_picker/bottom_picker.dart';
import 'package:material_ui/material_ui.dart';

// Project imports:
import 'package:interview_practice/core/app/colors/app_palette.dart';
import 'package:interview_practice/core/app/themes/data/app_text.dart';
import 'package:interview_practice/core/utils/sizer/design_size.dart';

/// Shared look of the `bottom_picker` wheel sheets: dark background, title
/// with a close button, and a full-width save button.
class AppBottomPicker {
  const AppBottomPicker._();

  static const Color background = AppPalette.surfaceContainer;

  static double get height => 320.dsp;

  static double get itemExtent => 40.dsp;

  static TextStyle get wheelTextStyle =>
      AppText.sans(22, height: 28, weight: FontWeight.w500);

  /// Title and close button.
  static Widget Function(BuildContext context) header(String title) =>
      (context) => Row(
            children: [
              Expanded(
                child: Text(
                  title,
                  style: AppText.sans(17, height: 24, weight: FontWeight.w600),
                ),
              ),
              IconButton(
                tooltip: MaterialLocalizations.of(context).closeButtonTooltip,
                onPressed: () => Navigator.of(context).pop(),
                icon: Icon(
                  Icons.close_rounded,
                  size: 22.dsp,
                  color: AppPalette.onSurfaceVariant,
                ),
              ),
            ],
          );

  /// Save button: closes the sheet and passes the wheel's current value.
  static Widget Function(BottomPicker<dynamic> picker, BuildContext context)
      saveButton<T>(String label, ValueChanged<T> onSaved) =>
          (picker, context) => Padding(
                padding: EdgeInsets.fromLTRB(16.dsp, 0, 16.dsp, 8.dsp),
                child: SizedBox(
                  width: double.infinity,
                  height: 48.dsp,
                  child: FilledButton(
                    style: FilledButton.styleFrom(
                      backgroundColor: AppPalette.primaryStrong,
                      foregroundColor: AppPalette.onPrimaryStrong,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10.dsp),
                      ),
                    ),
                    onPressed: () {
                      final value = picker.currentValue as T?;
                      Navigator.of(context).pop();
                      if (value != null) onSaved(value);
                    },
                    child: Text(
                      label,
                      style: AppText.sans(
                        15,
                        height: 20,
                        weight: FontWeight.w600,
                        color: AppPalette.onPrimaryStrong,
                      ),
                    ),
                  ),
                ),
              );
}
