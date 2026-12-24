import 'package:flutter/material.dart';
import '../../models/models.dart';
import '../../state/app_state.dart';
import '../../widgets/safety_banner.dart';

class SpeciesDetailScreen extends StatelessWidget {
  final AppState appState;
  final SnakeSpecies species;

  const SpeciesDetailScreen({
    super.key,
    required this.appState,
    required this.species,
  });

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: appState,
      builder: (context, _) {
        final isBookmarked = appState.bookmarks.contains(species.id);
        final isVenomous = species.venomClassification ==
            VenomClassification.medicallySignificantVenomous;

        return Scaffold(
          appBar: AppBar(
            title: Text(species.commonName),
            actions: [
              IconButton(
                tooltip: isBookmarked ? 'Remove bookmark' : 'Bookmark species',
                icon: Icon(
                  isBookmarked ? Icons.bookmark : Icons.bookmark_border,
                ),
                onPressed: () => appState.toggleBookmark(species.id),
              ),
            ],
          ),
          body: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              SafetyBanner(
                isEmergency: isVenomous,
                title: species.venomClassification.label,
                message:
                    'Educational reference only. Never attempt to handle or judge safety solely from visual traits.',
              ),
              const SizedBox(height: 16),
              Text(
                species.commonName,
                style: Theme.of(context)
                    .textTheme
                    .headlineSmall
                    ?.copyWith(fontWeight: FontWeight.bold),
              ),
              Text(
                species.scientificName,
                style: Theme.of(context)
                    .textTheme
                    .titleMedium
                    ?.copyWith(fontStyle: FontStyle.italic),
              ),
              if (species.regionalNames.isNotEmpty) ...[
                const SizedBox(height: 6),
                Text('Regional names: ${species.regionalNames.join(', ')}'),
              ],
              const SizedBox(height: 16),
              _DetailSection(title: 'Overview', body: species.description),
              _DetailSection(title: 'Habitat', body: species.habitat),
              _DetailSection(
                  title: 'Geographical Distribution', body: species.distribution),
              _DetailSection(title: 'Behaviour', body: species.behaviour),
              _DetailSection(
                title: 'Safety Recommendations',
                body: species.safetyRecommendations,
              ),
              _DetailSection(
                title: 'Sources',
                body: species.sources.join(' • '),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _DetailSection extends StatelessWidget {
  final String title;
  final String body;

  const _DetailSection({required this.title, required this.body});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title,
                  style: Theme.of(context)
                      .textTheme
                      .titleSmall
                      ?.copyWith(fontWeight: FontWeight.bold)),
              const SizedBox(height: 4),
              Text(body),
            ],
          ),
        ),
      ),
    );
  }
}
