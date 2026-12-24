import 'package:flutter/material.dart';
import '../../core/constants/app_constants.dart';
import '../../core/l10n/app_strings.dart';
import '../../core/theme/app_theme.dart';
import '../../state/app_state.dart';
import '../../widgets/emergency_bar.dart';
import '../education/education_screen.dart';
import '../emergency/encounter_safety_screen.dart';
import '../emergency/first_aid_screen.dart';
import '../identification/identification_history_screen.dart';
import '../reports/encounter_reports_screen.dart';
import '../rescue/saved_contacts_screen.dart';

class HomeDashboardScreen extends StatelessWidget {
  final AppState appState;

  const HomeDashboardScreen({super.key, required this.appState});

  @override
  Widget build(BuildContext context) {
    final strings = AppStrings(appState.preferences.localeCode);
    final user = appState.currentUser;
    final history = appState.userIdHistory;
    final contacts = appState.userContacts;

    return Scaffold(
      appBar: AppBar(
        title: const Text(AppConstants.appName),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: Chip(
              backgroundColor: appState.isOnline
                  ? AppColors.secondary.withValues(alpha: 0.25)
                  : AppColors.warning.withValues(alpha: 0.25),
              label: Text(
                appState.isOnline ? strings.offlineAvailable : 'Offline Mode',
                style: const TextStyle(fontSize: 11, color: Colors.white),
              ),
            ),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          EmergencyBar(appState: appState),
          const SizedBox(height: 16),
          Text(
            user.isGuest
                ? 'Welcome, Guest'
                : 'Welcome back, ${user.name}',
            style: Theme.of(context)
                .textTheme
                .headlineSmall
                ?.copyWith(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 4),
          Text(
            strings.tagline,
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          const SizedBox(height: 16),
          GridView.count(
            crossAxisCount: 2,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            mainAxisSpacing: 12,
            crossAxisSpacing: 12,
            childAspectRatio: 1.45,
            children: [
              _ActionCard(
                icon: Icons.camera_alt_outlined,
                title: strings.identifySnake,
                subtitle: 'Photo or demo sample',
                onTap: () => appState.setTabIndex(1),
              ),
              _ActionCard(
                icon: Icons.support_agent,
                title: strings.findRescuer,
                subtitle: 'Directory & contacts',
                onTap: () => appState.setTabIndex(3),
              ),
              _ActionCard(
                icon: Icons.medical_services_outlined,
                title: strings.snakebiteFirstAid,
                subtitle: 'WHO/NCDC offline guide',
                onTap: () => Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) => FirstAidScreen(appState: appState),
                  ),
                ),
              ),
              _ActionCard(
                icon: Icons.shield_outlined,
                title: strings.encounterSafety,
                subtitle: 'Scenario checklists',
                onTap: () => Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) => const EncounterSafetyScreen(),
                  ),
                ),
              ),
              _ActionCard(
                icon: Icons.menu_book_outlined,
                title: strings.encyclopedia,
                subtitle: '${appState.allSpecies.length} Indian species',
                onTap: () => appState.setTabIndex(2),
              ),
              _ActionCard(
                icon: Icons.school_outlined,
                title: 'Awareness & Quiz',
                subtitle: 'Prevention & myths',
                onTap: () => Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) => const EducationScreen(),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Card(
            child: ListTile(
              leading: const Icon(Icons.lightbulb_outline,
                  color: AppColors.warning),
              title: const Text('Daily Snake Safety Tip'),
              subtitle: Text(appState.dailyTip),
            ),
          ),
          const SizedBox(height: 12),
          Card(
            child: ListTile(
              leading: const Icon(Icons.assignment_outlined),
              title: const Text('Private Encounter Reports'),
              subtitle: Text(
                  '${appState.userReports.length} local report(s) saved on device'),
              trailing: const Icon(Icons.chevron_right),
              onTap: () => Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) => EncounterReportsScreen(appState: appState),
                ),
              ),
            ),
          ),
          const SizedBox(height: 12),
          Card(
            child: ListTile(
              leading: const Icon(Icons.history),
              title: const Text('Recent Identification History'),
              subtitle: Text(history.isEmpty
                  ? 'No identifications recorded yet'
                  : 'Latest: ${history.first.possibleSpeciesId ?? 'Inconclusive'}'),
              trailing: const Icon(Icons.chevron_right),
              onTap: () => Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) =>
                      IdentificationHistoryScreen(appState: appState),
                ),
              ),
            ),
          ),
          const SizedBox(height: 12),
          Card(
            child: ListTile(
              leading: const Icon(Icons.contacts_outlined),
              title: const Text('Saved Emergency Contacts'),
              subtitle: Text('${contacts.length} saved contact(s)'),
              trailing: const Icon(Icons.chevron_right),
              onTap: () => Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) => SavedContactsScreen(appState: appState),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ActionCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  const _ActionCard({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, color: AppColors.primary, size: 28),
              const SizedBox(height: 8),
              Text(
                title,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: Theme.of(context)
                    .textTheme
                    .titleSmall
                    ?.copyWith(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 2),
              Text(
                subtitle,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: Theme.of(context).textTheme.bodySmall,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
