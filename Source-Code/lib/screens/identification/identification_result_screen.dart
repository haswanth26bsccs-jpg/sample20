import 'package:flutter/material.dart';
import '../../core/constants/app_constants.dart';
import '../../models/models.dart';
import '../../state/app_state.dart';
import '../../widgets/safety_banner.dart';
import '../emergency/emergency_assistance_screen.dart';
import '../encyclopedia/species_detail_screen.dart';

class IdentificationResultScreen extends StatelessWidget {
  final AppState appState;
  final IdentificationRecord record;

  const IdentificationResultScreen({
    super.key,
    required this.appState,
    required this.record,
  });

  @override
  Widget build(BuildContext context) {
    final species = record.possibleSpeciesId == null
        ? null
        : appState.allSpecies
            .where((s) => s.id == record.possibleSpeciesId)
            .firstOrNull;

    return Scaffold(
      appBar: AppBar(title: const Text('Identification Result')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          SafetyBanner(
            isEmergency: species?.venomClassification ==
                VenomClassification.medicallySignificantVenomous,
            title: record.isDemo
                ? 'DEMONSTRATION RESULT — NOT A LIVE PREDICTION'
                : 'INCONCLUSIVE / MODEL UNAVAILABLE',
            message: AppConstants.aiLimitationWarning,
          ),
          const SizedBox(height: 16),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    species != null
                        ? 'Possible Species (Demo): ${species.commonName}'
                        : 'Species Unidentified / Inconclusive',
                    style: Theme.of(context)
                        .textTheme
                        .titleLarge
                        ?.copyWith(fontWeight: FontWeight.bold),
                  ),
                  if (species != null) ...[
                    const SizedBox(height: 4),
                    Text(
                      species.scientificName,
                      style: const TextStyle(fontStyle: FontStyle.italic),
                    ),
                    const SizedBox(height: 8),
                    Text('Venom Classification: ${species.venomClassification.label}'),
                    Text('Distribution: ${species.distribution}'),
                  ],
                  const SizedBox(height: 10),
                  if (record.modelNote != null) Text(record.modelNote!),
                  const SizedBox(height: 10),
                  const Text(
                    'Recommended Action: Maintain at least 3 meters distance and contact an authorized wildlife rescuer.',
                    style: TextStyle(fontWeight: FontWeight.w600),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),
          if (species != null)
            FilledButton.icon(
              onPressed: () => Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) => SpeciesDetailScreen(
                    appState: appState,
                    species: species,
                  ),
                ),
              ),
              icon: const Icon(Icons.menu_book_outlined),
              label: const Text('View Species Encyclopedia Details'),
            ),
          const SizedBox(height: 8),
          OutlinedButton.icon(
            onPressed: () {
              Navigator.of(context).popUntil((r) => r.isFirst);
              appState.setTabIndex(3);
            },
            icon: const Icon(Icons.support_agent),
            label: const Text('Find a Snake Rescuer'),
          ),
          const SizedBox(height: 8),
          OutlinedButton.icon(
            onPressed: () => Navigator.of(context).push(
              MaterialPageRoute<void>(
                builder: (_) => EmergencyAssistanceScreen(appState: appState),
              ),
            ),
            icon: const Icon(Icons.emergency_outlined),
            label: const Text('Emergency Assistance (112)'),
          ),
        ],
      ),
    );
  }
}
