import 'package:flutter/material.dart';
import '../../core/theme/app_theme.dart';
import '../../models/models.dart';
import '../../state/app_state.dart';
import 'bookmarks_screen.dart';
import 'species_detail_screen.dart';

class EncyclopediaScreen extends StatefulWidget {
  final AppState appState;

  const EncyclopediaScreen({super.key, required this.appState});

  @override
  State<EncyclopediaScreen> createState() => _EncyclopediaScreenState();
}

class _EncyclopediaScreenState extends State<EncyclopediaScreen> {
  String _query = '';
  VenomClassification? _venomFilter;
  bool _sortAsc = true;

  @override
  Widget build(BuildContext context) {
    final filtered = widget.appState.allSpecies.where((s) {
      if (_venomFilter != null && s.venomClassification != _venomFilter) {
        return false;
      }
      if (_query.trim().isEmpty) return true;
      final q = _query.trim().toLowerCase();
      return s.commonName.toLowerCase().contains(q) ||
          s.scientificName.toLowerCase().contains(q) ||
          s.habitat.toLowerCase().contains(q) ||
          s.distribution.toLowerCase().contains(q) ||
          s.regionalNames.any((r) => r.toLowerCase().contains(q));
    }).toList()
      ..sort((a, b) => _sortAsc
          ? a.commonName.compareTo(b.commonName)
          : b.commonName.compareTo(a.commonName));

    return Scaffold(
      appBar: AppBar(
        title: const Text('Snake Encyclopedia'),
        actions: [
          IconButton(
            tooltip: 'Sort A-Z / Z-A',
            icon: const Icon(Icons.sort_by_alpha),
            onPressed: () => setState(() => _sortAsc = !_sortAsc),
          ),
          IconButton(
            tooltip: 'Bookmarks',
            icon: const Icon(Icons.bookmarks_outlined),
            onPressed: () => Navigator.of(context).push(
              MaterialPageRoute<void>(
                builder: (_) => BookmarksScreen(appState: widget.appState),
              ),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 12, 12, 6),
            child: TextField(
              decoration: const InputDecoration(
                prefixIcon: Icon(Icons.search),
                hintText: 'Search common, scientific, or Tamil/Hindi name...',
              ),
              onChanged: (v) => setState(() => _query = v),
            ),
          ),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
            child: Row(
              children: [
                FilterChip(
                  label: const Text('All'),
                  selected: _venomFilter == null,
                  onSelected: (_) => setState(() => _venomFilter = null),
                ),
                const SizedBox(width: 8),
                FilterChip(
                  label: const Text('Venomous (Medically Significant)'),
                  selected: _venomFilter ==
                      VenomClassification.medicallySignificantVenomous,
                  onSelected: (_) => setState(() => _venomFilter =
                      VenomClassification.medicallySignificantVenomous),
                ),
                const SizedBox(width: 8),
                FilterChip(
                  label: const Text('Non-Venomous'),
                  selected: _venomFilter == VenomClassification.nonVenomous,
                  onSelected: (_) => setState(
                      () => _venomFilter = VenomClassification.nonVenomous),
                ),
              ],
            ),
          ),
          Expanded(
            child: filtered.isEmpty
                ? const Center(
                    child: Text('No matching snake species found.'),
                  )
                : ListView.builder(
                    itemCount: filtered.length,
                    itemBuilder: (context, index) {
                      final s = filtered[index];
                      final isVenomous = s.venomClassification ==
                          VenomClassification.medicallySignificantVenomous;
                      return Card(
                        margin: const EdgeInsets.symmetric(
                            horizontal: 12, vertical: 5),
                        child: ListTile(
                          leading: Icon(
                            isVenomous
                                ? Icons.warning_amber_rounded
                                : Icons.menu_book_outlined,
                            color: isVenomous
                                ? AppColors.emergency
                                : AppColors.secondary,
                          ),
                          title: Text(s.commonName),
                          subtitle: Text(
                            '${s.scientificName} • ${s.venomClassification.label}',
                          ),
                          trailing: const Icon(Icons.chevron_right),
                          onTap: () {
                            widget.appState.recordViewedSpecies(s.id);
                            Navigator.of(context).push(
                              MaterialPageRoute<void>(
                                builder: (_) => SpeciesDetailScreen(
                                  appState: widget.appState,
                                  species: s,
                                ),
                              ),
                            );
                          },
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
