import 'package:flutter/material.dart';
import '../core/theme/app_theme.dart';
import '../screens/emergency/emergency_assistance_screen.dart';
import '../screens/emergency/first_aid_screen.dart';
import '../state/app_state.dart';

class EmergencyBar extends StatelessWidget {
  final AppState appState;

  const EmergencyBar({super.key, required this.appState});

  @override
  Widget build(BuildContext context) {
    return Semantics(
      container: true,
      label: 'Emergency assistance quick access',
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: AppColors.emergency,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Row(
              children: [
                Icon(Icons.emergency, color: Colors.white, size: 24),
                SizedBox(width: 8),
                Expanded(
                  child: Text(
                    'SUSPECTED SNAKEBITE OR EMERGENCY?',
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 14,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 6),
            const Text(
              'Do not wait for species identification. Call 112 and go to the nearest hospital immediately.',
              style: TextStyle(color: Colors.white, fontSize: 12),
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                Expanded(
                  child: FilledButton.icon(
                    style: FilledButton.styleFrom(
                      backgroundColor: Colors.white,
                      foregroundColor: AppColors.emergency,
                    ),
                    onPressed: () {
                      Navigator.of(context).push(
                        MaterialPageRoute<void>(
                          builder: (_) =>
                              EmergencyAssistanceScreen(appState: appState),
                        ),
                      );
                    },
                    icon: const Icon(Icons.call),
                    label: const Text('Emergency (112)'),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: OutlinedButton.icon(
                    style: OutlinedButton.styleFrom(
                      foregroundColor: Colors.white,
                      side: const BorderSide(color: Colors.white),
                    ),
                    onPressed: () {
                      Navigator.of(context).push(
                        MaterialPageRoute<void>(
                          builder: (_) => FirstAidScreen(appState: appState),
                        ),
                      );
                    },
                    icon: const Icon(Icons.medical_services_outlined),
                    label: const Text('First Aid'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
