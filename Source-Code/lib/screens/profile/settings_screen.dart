import 'package:flutter/material.dart';
import '../../core/l10n/app_strings.dart';
import '../../state/app_state.dart';

class SettingsScreen extends StatelessWidget {
  final AppState appState;

  const SettingsScreen({super.key, required this.appState});

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: appState,
      builder: (context, _) {
        final prefs = appState.preferences;
        final strings = AppStrings(prefs.localeCode);

        return Scaffold(
          appBar: AppBar(title: Text(strings.settings)),
          body: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              ListTile(
                title: Text(strings.language),
                subtitle: Text(prefs.localeCode == 'ta'
                    ? 'தமிழ் (Tamil — medical review required before public launch)'
                    : 'English'),
                trailing: DropdownButton<String>(
                  value: prefs.localeCode,
                  items: const [
                    DropdownMenuItem(value: 'en', child: Text('English')),
                    DropdownMenuItem(value: 'ta', child: Text('தமிழ் (Tamil)')),
                  ],
                  onChanged: (v) {
                    if (v != null) appState.setLocale(v);
                  },
                ),
              ),
              ListTile(
                title: const Text('Theme Mode'),
                trailing: DropdownButton<ThemeMode>(
                  value: prefs.themeMode,
                  items: const [
                    DropdownMenuItem(
                        value: ThemeMode.system, child: Text('System')),
                    DropdownMenuItem(
                        value: ThemeMode.light, child: Text('Light')),
                    DropdownMenuItem(
                        value: ThemeMode.dark, child: Text('Dark')),
                  ],
                  onChanged: (v) {
                    if (v != null) appState.setThemeMode(v);
                  },
                ),
              ),
              SwitchListTile(
                title: const Text('Retain Identification Photos'),
                subtitle: const Text(
                    'Turn off to avoid saving local image paths in history.'),
                value: prefs.retainImages,
                onChanged: appState.setRetainImages,
              ),
              const Divider(),
              ListTile(
                leading: const Icon(Icons.restore),
                title: const Text('Reset Demonstration Data'),
                subtitle: const Text(
                    'Removes only demo identification records; keeps your reports and contacts.'),
                onTap: () async {
                  await appState.resetDemoDataOnly();
                  if (context.mounted) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                          content: Text('Demonstration records cleared.')),
                    );
                  }
                },
              ),
              if (!appState.isGuest)
                ListTile(
                  leading: Icon(Icons.delete_forever,
                      color: Theme.of(context).colorScheme.error),
                  title: const Text('Delete Local Account'),
                  onTap: () async {
                    final ok = await showDialog<bool>(
                      context: context,
                      builder: (ctx) => AlertDialog(
                        title: const Text('Delete Local Account?'),
                        content: const Text(
                            'This permanently deletes your local account and its saved records.'),
                        actions: [
                          TextButton(
                            onPressed: () => Navigator.pop(ctx, false),
                            child: const Text('Cancel'),
                          ),
                          FilledButton(
                            onPressed: () => Navigator.pop(ctx, true),
                            child: const Text('Delete'),
                          ),
                        ],
                      ),
                    );
                    if (ok == true) {
                      await appState.deleteCurrentAccount();
                      if (context.mounted) Navigator.of(context).pop();
                    }
                  },
                ),
            ],
          ),
        );
      },
    );
  }
}
