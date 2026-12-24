import 'package:flutter/material.dart';
import '../../core/l10n/app_strings.dart';
import '../../state/app_state.dart';
import '../encyclopedia/encyclopedia_screen.dart';
import '../identification/identify_screen.dart';
import '../profile/profile_screen.dart';
import '../rescue/rescuer_directory_screen.dart';
import 'home_dashboard_screen.dart';

class MainShell extends StatelessWidget {
  final AppState appState;

  const MainShell({super.key, required this.appState});

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: appState,
      builder: (context, _) {
        final strings = AppStrings(appState.preferences.localeCode);
        final pages = [
          HomeDashboardScreen(appState: appState),
          IdentifyScreen(appState: appState),
          EncyclopediaScreen(appState: appState),
          RescuerDirectoryScreen(appState: appState),
          ProfileScreen(appState: appState),
        ];

        return PopScope(
          canPop: appState.selectedTabIndex == 0,
          onPopInvokedWithResult: (didPop, _) {
            if (!didPop && appState.selectedTabIndex != 0) {
              appState.setTabIndex(0);
            }
          },
          child: Scaffold(
            body: IndexedStack(
              index: appState.selectedTabIndex,
              children: pages,
            ),
            bottomNavigationBar: NavigationBar(
              selectedIndex: appState.selectedTabIndex,
              onDestinationSelected: appState.setTabIndex,
              destinations: [
                NavigationDestination(
                  icon: const Icon(Icons.home_outlined),
                  selectedIcon: const Icon(Icons.home),
                  label: strings.home,
                ),
                NavigationDestination(
                  icon: const Icon(Icons.camera_alt_outlined),
                  selectedIcon: const Icon(Icons.camera_alt),
                  label: strings.identify,
                ),
                NavigationDestination(
                  icon: const Icon(Icons.menu_book_outlined),
                  selectedIcon: const Icon(Icons.menu_book),
                  label: strings.encyclopedia,
                ),
                NavigationDestination(
                  icon: const Icon(Icons.support_agent_outlined),
                  selectedIcon: const Icon(Icons.support_agent),
                  label: strings.rescue,
                ),
                NavigationDestination(
                  icon: const Icon(Icons.person_outline),
                  selectedIcon: const Icon(Icons.person),
                  label: strings.profile,
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
