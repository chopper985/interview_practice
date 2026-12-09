// Dart imports:
import 'dart:async';

// Flutter imports:
import 'package:flutter/services.dart';

// Package imports:
import 'package:flutter_native_splash/flutter_native_splash.dart';
import 'package:i18n_extension/i18n_extension.dart';
import 'package:material_ui/material_ui.dart';

// Project imports:
import 'package:hirebound/core/analytics/app_firebase.dart';
import 'package:hirebound/core/app/application/application.dart';
import 'package:hirebound/core/app/languages/service/service.dart';
import 'package:hirebound/core/app/themes/data/app_themes.dart';
import 'package:hirebound/features/app/app.dart';

Future<void> main() async {
  await runZonedGuarded(
    () async {
      final WidgetsBinding widgetsBinding =
          WidgetsFlutterBinding.ensureInitialized();
      // Keep native splash screen up until app is finished bootstrapping
      FlutterNativeSplash.preserve(widgetsBinding: widgetsBinding);

      // The Android launch theme is fullscreen; bring the system bars back
      // and draw edge to edge with light icons over the dark UI.
      SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
      SystemChrome.setSystemUIOverlayStyle(AppTheme.systemOverlayStyle);

      // Before anything else, so startup errors reach Crashlytics.
      await AppFirebase.initialize();
      await Application.initialAppLication();

      runApp(
        I18n(
          initialLocale: LanguageService().getLocale().locale,
          child: const App(),
        ),
      );
    },
    AppFirebase.recordError,
  );
}
