import 'package:device_preview/device_preview.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

import 'core/app_state.dart';
import 'core/theme.dart';
import 'screens/splash_screen.dart';

void main() {
  runApp(
    DevicePreview(
      enabled: !kReleaseMode, // Enabled in debug mode
      builder: (context) => const PlayMateApp(),
    ),
  );
}

class PlayMateApp extends StatelessWidget {
  final Widget home;

  const PlayMateApp({super.key, this.home = const SplashScreen()});

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: appState,
      builder: (context, _) => MaterialApp(
        title: 'PlayMate',
        debugShowCheckedModeBanner: false,
        // The app's own language switch decides the locale.
        locale: appState.locale,
        supportedLocales: const [Locale('ar'), Locale('en')],
        localizationsDelegates: GlobalMaterialLocalizations.delegates,
        builder: DevicePreview.appBuilder,
        theme: buildTheme(appState.locale),
        home: home,
      ),
    );
  }
}
