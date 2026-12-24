import 'package:flutter/material.dart';
import '../../core/theme/app_theme.dart';
import '../../data/bundled/bundled_safety.dart';
import '../../widgets/safety_banner.dart';

class EncounterSafetyScreen extends StatelessWidget {
  const EncounterSafetyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Snake Encounter Safety')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const SafetyBanner(
            title: 'Never Handle or Provoke a Snake',
            message:
                'Remain calm, step back safely, keep children and pets away, and contact an authorized wildlife rescuer.',
          ),
          const SizedBox(height: 12),
          ...bundledSafetyScenarios.map(
            (scenario) => Card(
              margin: const EdgeInsets.only(bottom: 12),
              child: ExpansionTile(
                leading:
                    const Icon(Icons.shield_outlined, color: AppColors.primary),
                title: Text(scenario.title,
                    style: const TextStyle(fontWeight: FontWeight.bold)),
                subtitle: Text(scenario.summary),
                children: scenario.steps
                    .map(
                      (step) => ListTile(
                        dense: true,
                        leading: const Icon(Icons.arrow_right),
                        title: Text(step),
                      ),
                    )
                    .toList(),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
