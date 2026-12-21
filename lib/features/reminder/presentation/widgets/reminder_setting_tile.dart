// Package imports:
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

// Project imports:
import 'package:hirebound/core/app/colors/app_palette.dart';
import 'package:hirebound/core/app/languages/data/localization.dart';
import 'package:hirebound/core/app/themes/data/app_text.dart';
import 'package:hirebound/core/utils/sizer/design_size.dart';
import 'package:hirebound/core/utils/widgets/app_toast.dart';
import 'package:hirebound/features/reminder/presentation/cubit/reminder_cubit.dart';
import 'package:hirebound/features/reminder/presentation/widgets/reminder_time_picker.dart';

/// "Daily practice reminder" switch and time, in the Profile settings.
/// Needs a [ReminderCubit] above (provided by the Profile route).
class ReminderSettingTile extends StatelessWidget {
  const ReminderSettingTile({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<ReminderCubit, ReminderState>(
      listenWhen: (previous, current) =>
          !previous.permissionDenied && current.permissionDenied,
      listener: (context, _) =>
          AppToast.error(Strings.reminderPermissionDenied.i18n),
      builder: (context, state) {
        final cubit = context.read<ReminderCubit>();
        final settings = state.settings;
        final time = TimeOfDay(hour: settings.hour, minute: settings.minute);
        return Material(
          color: AppPalette.surfaceContainer,
          borderRadius: BorderRadius.circular(8.dsp),
          child: Padding(
            padding: EdgeInsets.fromLTRB(16.dsp, 8.dsp, 8.dsp, 8.dsp),
            child: Column(
              children: [
                Row(
                  children: [
                    Icon(
                      Icons.notifications_active_outlined,
                      size: 20.dsp,
                      color: AppPalette.primary,
                    ),
                    SizedBox(width: 10.dsp),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            Strings.reminderTitle.i18n,
                            style: AppText.sans(
                              14,
                              height: 20,
                              weight: FontWeight.w600,
                            ),
                          ),
                          Text(
                            Strings.reminderHint.i18n,
                            style: AppText.sans(
                              11,
                              height: 14,
                              color: AppPalette.onSurfaceVariant,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Transform.scale(
                      scale: 0.8,
                      child: Switch(
                        value: settings.enabled,
                        activeThumbColor: AppPalette.primaryStrong,
                        materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                        onChanged: state.saving ? null : cubit.setEnabled,
                      ),
                    ),
                  ],
                ),
                if (settings.enabled)
                  ListTile(
                    contentPadding: EdgeInsets.only(left: 30.dsp),
                    dense: true,
                    title: Text(
                      Strings.reminderTime.i18n,
                      style: AppText.sans(12, height: 16),
                    ),
                    trailing: Text(
                      time.format(context),
                      style: AppText.mono(
                        13,
                        height: 18,
                        color: AppPalette.primary,
                      ),
                    ),
                    onTap: () => showReminderTimePicker(
                      context,
                      initial: time,
                      onSelected: (picked) =>
                          cubit.setTime(picked.hour, picked.minute),
                    ),
                  ),
              ],
            ),
          ),
        );
      },
    );
  }
}
