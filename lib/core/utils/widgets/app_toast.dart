// Package imports:
import 'package:material_ui/material_ui.dart';
import 'package:toastification/toastification.dart';

// Project imports:
import 'package:interview_practice/core/app/colors/app_palette.dart';
import 'package:interview_practice/core/app/themes/data/app_text.dart';

/// App-wide toasts (replaces SnackBars). Needs the [ToastificationWrapper]
/// above the app, so a toast stays visible after the screen that showed it
/// is popped or replaced.
class AppToast {
  const AppToast._();

  static const Duration _duration = Duration(seconds: 3);

  static void success(String message) =>
      _show(message, ToastificationType.success, AppPalette.teal);

  static void error(String message) =>
      _show(message, ToastificationType.error, AppPalette.error);

  static void info(String message) =>
      _show(message, ToastificationType.info, AppPalette.primary);

  static void _show(String message, ToastificationType type, Color accent) {
    // One toast at a time, like the SnackBars it replaces.
    toastification.dismissAll(delayForAnimation: false);
    toastification.show(
      type: type,
      style: ToastificationStyle.flat,
      alignment: Alignment.topCenter,
      autoCloseDuration: _duration,
      title: Text(
        message,
        maxLines: 3,
        overflow: TextOverflow.ellipsis,
        style: AppText.sans(14, height: 20, weight: FontWeight.w500),
      ),
      primaryColor: accent,
      backgroundColor: AppPalette.surfaceHighest,
      foregroundColor: AppPalette.onSurface,
      borderSide: BorderSide(color: accent.withValues(alpha: 0.5)),
      borderRadius: BorderRadius.circular(12),
      showProgressBar: false,
      closeOnClick: true,
      dragToClose: true,
    );
  }
}
