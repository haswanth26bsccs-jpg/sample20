import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../core/constants/app_constants.dart';
import '../../core/theme/app_theme.dart';
import '../../services/launcher_service.dart';
import '../../state/app_state.dart';
import '../../widgets/safety_banner.dart';
import 'first_aid_screen.dart';

class EmergencyAssistanceScreen extends StatelessWidget {
  final AppState appState;

  const EmergencyAssistanceScreen({super.key, required this.appState});

  String _buildEmergencyMessage() {
    final loc = appState.currentLocation?.label ?? '[insert your location]';
    return 'I need urgent medical assistance for a possible snakebite. '
        'My location is $loc. Please contact emergency services and arrange medical assistance.';
  }

  @override
  Widget build(BuildContext context) {
    final contacts = appState.userContacts;
    final message = _buildEmergencyMessage();

    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.emergency,
        foregroundColor: Colors.white,
        title: const Text('Emergency Assistance'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const SafetyBanner(
            isEmergency: true,
            title: 'Suspected Snakebite Emergency',
            message:
                'Do not wait for symptoms or try to catch/photograph the snake. Reach a hospital immediately.',
          ),
          const SizedBox(height: 16),
          FilledButton.icon(
            style: FilledButton.styleFrom(
              backgroundColor: AppColors.emergency,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(vertical: 16),
            ),
            onPressed: () async {
              final ok =
                  await LauncherService.dialNumber(AppConstants.emergencyNumberIndia);
              if (context.mounted && !ok) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text(
                        'Could not open phone dialer on this device. Dial 112 manually.'),
                  ),
                );
              }
            },
            icon: const Icon(Icons.call),
            label: const Text('Call National Emergency (112)'),
          ),
          const SizedBox(height: 10),
          OutlinedButton.icon(
            onPressed: () => Navigator.of(context).push(
              MaterialPageRoute<void>(
                builder: (_) => FirstAidScreen(appState: appState),
              ),
            ),
            icon: const Icon(Icons.medical_services_outlined),
            label: const Text('View Snakebite First Aid (Offline)'),
          ),
          const SizedBox(height: 10),
          OutlinedButton.icon(
            onPressed: () =>
                LauncherService.openMapsQuery('hospital emergency near me'),
            icon: const Icon(Icons.local_hospital_outlined),
            label: const Text('Search Nearby Hospitals in Maps'),
          ),
          const SizedBox(height: 16),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Prepared Emergency Message',
                      style: Theme.of(context)
                          .textTheme
                          .titleSmall
                          ?.copyWith(fontWeight: FontWeight.bold)),
                  const SizedBox(height: 8),
                  Text(message),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      OutlinedButton.icon(
                        onPressed: () async {
                          await Clipboard.setData(ClipboardData(text: message));
                          if (context.mounted) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                  content: Text('Emergency message copied.')),
                            );
                          }
                        },
                        icon: const Icon(Icons.copy),
                        label: const Text('Copy Message'),
                      ),
                      const SizedBox(width: 8),
                      OutlinedButton.icon(
                        onPressed: () async {
                          await appState.refreshLocation();
                        },
                        icon: const Icon(Icons.my_location),
                        label: const Text('Attach GPS'),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          Text('Saved Emergency Contacts',
              style: Theme.of(context)
                  .textTheme
                  .titleMedium
                  ?.copyWith(fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          if (contacts.isEmpty)
            const Text(
                'No personal emergency contacts saved yet. Add contacts from Profile or Home.')
          else
            ...contacts.map(
              (c) => Card(
                child: ListTile(
                  title: Text(c.name),
                  subtitle: Text('${c.role} • ${c.phone}'),
                  trailing: IconButton(
                    tooltip: 'Call ${c.name}',
                    icon: const Icon(Icons.call, color: AppColors.emergency),
                    onPressed: () => LauncherService.dialNumber(c.phone),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
