import 'package:flutter/material.dart';
import '../../core/utils/validators.dart';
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

  Future<void> _editName(BuildContext context) async {
    final formKey = GlobalKey<FormState>();
    final ctrl = TextEditingController(text: appState.currentUser.name);
    await showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Edit Profile Name'),
        content: Form(
          key: formKey,
          child: TextFormField(
            controller: ctrl,
            decoration: const InputDecoration(labelText: 'Full Name'),
            validator: Validators.validateName,
          ),
        ),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(ctx), child: const Text('Cancel')),
          FilledButton(
            onPressed: () async {
              if (!formKey.currentState!.validate()) return;
              await appState.updateProfileName(ctrl.text);
              if (ctx.mounted) Navigator.pop(ctx);
            },
            child: const Text('Save'),
          ),
        ],
      ),
    );
  }

  Future<void> _changePassword(BuildContext context) async {
    final formKey = GlobalKey<FormState>();
    final curCtrl = TextEditingController();
    final newCtrl = TextEditingController();
    String? err;
    await showDialog<void>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setDialogState) => AlertDialog(
          title: const Text('Change Password'),
          content: Form(
            key: formKey,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (err != null)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: Text(err!,
                        style: TextStyle(
                            color: Theme.of(ctx).colorScheme.error)),
                  ),
                TextFormField(
                  controller: curCtrl,
                  obscureText: true,
                  decoration:
                      const InputDecoration(labelText: 'Current Password'),
                  validator: Validators.validatePassword,
                ),
                const SizedBox(height: 8),
                TextFormField(
                  controller: newCtrl,
                  obscureText: true,
                  decoration: const InputDecoration(labelText: 'New Password'),
                  validator: Validators.validatePassword,
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
                onPressed: () => Navigator.pop(ctx),
                child: const Text('Cancel')),
            FilledButton(
              onPressed: () async {
                if (!formKey.currentState!.validate()) return;
                final res = await appState.changePassword(
                    curCtrl.text, newCtrl.text);
                if (res != null) {
                  setDialogState(() => err = res);
                  return;
                }
                if (ctx.mounted) {
                  Navigator.pop(ctx);
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Password updated.')),
                  );
                }
              },
              child: const Text('Update'),
            ),
          ],
        ),
      ),
    );
  }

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
                  leading: const Icon(Icons.edit_outlined),
                  title: const Text('Edit Profile Name'),
                  onTap: () => _editName(context),
                ),
                ListTile(
                  leading: const Icon(Icons.lock_outline),
                  title: const Text('Change Password'),
                  onTap: () => _changePassword(context),
                ),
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
