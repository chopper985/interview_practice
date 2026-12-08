// Package imports:
import 'package:bottom_picker/bottom_picker.dart';
import 'package:material_ui/material_ui.dart';

// Project imports:
import 'package:interview_practice/core/app/languages/data/localization.dart';
import 'package:interview_practice/core/utils/widgets/app_bottom_picker.dart';

/// Bottom sheet wheel picker (24h) for the daily reminder time; calls
/// [onSelected] when the learner taps Save.
void showReminderTimePicker(
  BuildContext context, {
  required TimeOfDay initial,
  required ValueChanged<TimeOfDay> onSelected,
}) {
  BottomPicker<DateTime>.time(
    initialTime: Time(hours: initial.hour, minutes: initial.minute),
    use24hFormat: true,
    dismissable: true,
    backgroundColor: AppBottomPicker.background,
    pickerTextStyle: AppBottomPicker.wheelTextStyle,
    itemExtent: AppBottomPicker.itemExtent,
    height: AppBottomPicker.height,
    headerBuilder: AppBottomPicker.header(Strings.reminderTime.i18n),
    buttonBuilder: AppBottomPicker.saveButton<DateTime>(
      Strings.reminderTimeSave.i18n,
      (value) => onSelected(TimeOfDay(hour: value.hour, minute: value.minute)),
    ),
  ).show(context);
}
