import 'package:flutter/material.dart';
import 'core/constants/app_constants.dart';
import 'core/theme/app_theme.dart';
import 'screens/auth/splash_screen.dart';
import 'state/app_state.dart';

class SnakeSafeApp extends StatelessWidget {
  final AppState appState;

  const SnakeSafeApp({super.key, required this.appState});

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: appState,
      builder: (context, _) {
        return MaterialApp(
          title: AppConstants.appName,
          debugShowCheckedModeBanner: false,
          theme: AppTheme.light(),
          darkTheme: AppTheme.dark(),
          themeMode: appState.preferences.themeMode,
          home: SplashScreen(appState: appState),
        );
      },
    );
  }
}
