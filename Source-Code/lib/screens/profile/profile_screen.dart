import 'package:flutter/material.dart';
import '../../state/app_state.dart';
import '../auth/login_screen.dart';
import '../encyclopedia/bookmarks_screen.dart';
import '../identification/identification_history_screen.dart';
import '../reports/encounter_reports_screen.dart';
import '../rescue/saved_contacts_screen.dart';
import 'help_support_screen.dart';
import 'settings_screen.dart';

class ProfileScreen extends StatelessWidget {
  final AppState appState;

  const ProfileScreen({super.key, required this.appState});

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: appState,
      builder: (context, _) {
        final user = appState.currentUser;
        return Scaffold(
          appBar: AppBar(title: const Text('Profile & Account')),
          body: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Card(
                child: ListTile(
                  leading: const CircleAvatar(child: Icon(Icons.person)),
                  title: Text(user.name),
                  subtitle: Text(
                    user.isGuest
                        ? 'Guest Session (Local)'
                        : '${user.email} (Local Prototype Account)',
                  ),
                ),
              ),
              const SizedBox(height: 12),
              if (user.isGuest)
                FilledButton.icon(
                  onPressed: () => Navigator.of(context).push(
                    MaterialPageRoute<void>(
                      builder: (_) => LoginScreen(appState: appState),
                    ),
                  ),
                  icon: const Icon(Icons.login),
                  label: const Text('Sign In / Create Local Account'),
                ),
              const SizedBox(height: 12),
              ListTile(
                leading: const Icon(Icons.assignment_outlined),
                title: const Text('Private Encounter Reports'),
                trailing: const Icon(Icons.chevron_right),
                onTap: () => Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) => EncounterReportsScreen(appState: appState),
                  ),
                ),
              ),
              ListTile(
                leading: const Icon(Icons.history),
                title: const Text('Identification History'),
                trailing: const Icon(Icons.chevron_right),
                onTap: () => Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) =>
                        IdentificationHistoryScreen(appState: appState),
                  ),
                ),
              ),
              ListTile(
                leading: const Icon(Icons.bookmarks_outlined),
                title: const Text('Bookmarked Species'),
                trailing: const Icon(Icons.chevron_right),
                onTap: () => Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) => BookmarksScreen(appState: appState),
                  ),
                ),
              ),
              ListTile(
                leading: const Icon(Icons.contacts_outlined),
                title: const Text('Saved Emergency Contacts'),
                trailing: const Icon(Icons.chevron_right),
                onTap: () => Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) => SavedContactsScreen(appState: appState),
                  ),
                ),
              ),
              ListTile(
                leading: const Icon(Icons.settings_outlined),
                title: const Text('Settings & Privacy'),
                trailing: const Icon(Icons.chevron_right),
                onTap: () => Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) => SettingsScreen(appState: appState),
                  ),
                ),
              ),
              ListTile(
                leading: const Icon(Icons.help_outline),
                title: const Text('Help, Sources & Medical Disclaimer'),
                trailing: const Icon(Icons.chevron_right),
                onTap: () => Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) => const HelpSupportScreen(),
                  ),
                ),
              ),
              if (!user.isGuest) ...[
                const Divider(),
                ListTile(
                  leading: const Icon(Icons.logout),
                  title: const Text('Logout'),
                  onTap: () => appState.logout(),
                ),
              ],
            ],
          ),
        );
      },
    );
  }
}
