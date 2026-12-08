// Package imports:
import 'package:bottom_picker/bottom_picker.dart';
import 'package:cupertino_ui/cupertino_ui.dart' show DatePickerDateOrder;
import 'package:material_ui/material_ui.dart';

// Project imports:
import 'package:interview_practice/core/app/colors/app_palette.dart';
import 'package:interview_practice/core/app/languages/data/localization.dart';
import 'package:interview_practice/core/app/themes/data/app_text.dart';
import 'package:interview_practice/core/utils/sizer/design_size.dart';
import 'package:interview_practice/core/utils/widgets/app_bottom_picker.dart';

/// Interview day and time, picked with a bottom sheet wheel (24h, 5-minute
/// steps, from today up to a year ahead); the cross clears it.
class InterviewDateField extends StatelessWidget {
  final DateTime? value;
  final ValueChanged<DateTime?> onChanged;

  const InterviewDateField({
    super.key,
    required this.value,
    required this.onChanged,
  });

  static const int minuteStep = 5;

  void _pick(BuildContext context) {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final current = value;
    // The wheel needs a start on the minute step and not before today.
    final start = current != null && current.isAfter(now)
        ? current
        : today.add(const Duration(days: 1, hours: 9));
    BottomPicker<DateTime>.dateTime(
      initialDateTime: DateTime(
        start.year,
        start.month,
        start.day,
        start.hour,
        start.minute - start.minute % minuteStep,
      ),
      minDateTime: today,
      maxDateTime: today.add(const Duration(days: 365)),
      minuteInterval: minuteStep,
      use24hFormat: true,
      dateOrder: DatePickerDateOrder.dmy,
      dismissable: true,
      backgroundColor: AppBottomPicker.background,
      pickerTextStyle: AppBottomPicker.wheelTextStyle,
      itemExtent: AppBottomPicker.itemExtent,
      height: AppBottomPicker.height,
      headerBuilder:
          AppBottomPicker.header(Strings.interviewDate.i18n),
      buttonBuilder: AppBottomPicker.saveButton<DateTime>(
        Strings.editProfileInterviewSave.i18n,
        onChanged,
      ),
    ).show(context);
  }

  @override
  Widget build(BuildContext context) {
    final date = value;
    final localizations = MaterialLocalizations.of(context);
    final label = date == null
        ? Strings.editProfileInterviewPick.i18n
        : '${localizations.formatMediumDate(date)} · '
            '${localizations.formatTimeOfDay(
              TimeOfDay.fromDateTime(date),
              alwaysUse24HourFormat: true,
            )}';
    return Row(
      children: [
        Expanded(
          child: OutlinedButton.icon(
            onPressed: () => _pick(context),
            style: OutlinedButton.styleFrom(
              minimumSize: Size.fromHeight(48.dsp),
              backgroundColor: AppPalette.surfaceLow,
              side: const BorderSide(color: AppPalette.surfaceHigh),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8.dsp),
              ),
              alignment: Alignment.centerLeft,
            ),
            icon: Icon(
              Icons.event_available,
              size: 18.dsp,
              color: AppPalette.primary,
            ),
            label: Text(
              label,
              style: AppText.sans(
                14,
                height: 20,
                color: date == null
                    ? AppPalette.onSurfaceVariant
                    : AppPalette.onSurface,
              ),
            ),
          ),
        ),
        if (date != null) ...[
          SizedBox(width: 8.dsp),
          IconButton(
            tooltip: Strings.onboardingClearDate.i18n,
            onPressed: () => onChanged(null),
            icon: Icon(
              Icons.close,
              size: 18.dsp,
              color: AppPalette.onSurfaceVariant,
            ),
          ),
        ],
      ],
    );
  }
}

/// "Remind me 2 hours before" switch; disabled until a date is picked.
class InterviewReminderSwitch extends StatelessWidget {
  final bool value;
  final bool enabled;
  final ValueChanged<bool> onChanged;

  const InterviewReminderSwitch({
    super.key,
    required this.value,
    required this.enabled,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final foreground =
        enabled ? AppPalette.onSurface : AppPalette.onSurfaceVariant;
    return Padding(
      padding: EdgeInsets.only(top: 8.dsp),
      child: Row(
        children: [
          Icon(
            Icons.notifications_active_outlined,
            size: 20.dsp,
            color: enabled ? AppPalette.primary : AppPalette.onSurfaceVariant,
          ),
          SizedBox(width: 10.dsp),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  Strings.editProfileInterviewRemind.i18n,
                  style: AppText.sans(
                    14,
                    height: 20,
                    weight: FontWeight.w600,
                    color: foreground,
                  ),
                ),
                Text(
                  Strings.editProfileInterviewRemindHint.i18n,
                  style: AppText.sans(
                    12,
                    height: 16,
                    color: AppPalette.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
          Switch(
            value: value && enabled,
            activeThumbColor: AppPalette.primaryStrong,
            onChanged: enabled ? onChanged : null,
          ),
        ],
      ),
    );
  }
}
