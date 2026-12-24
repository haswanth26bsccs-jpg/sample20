import 'package:flutter/material.dart';
import '../../core/utils/distance_utils.dart';
import '../../state/app_state.dart';
import '../../widgets/safety_banner.dart';
import 'rescuer_detail_screen.dart';
import 'saved_contacts_screen.dart';

class RescuerDirectoryScreen extends StatefulWidget {
  final AppState appState;

  const RescuerDirectoryScreen({super.key, required this.appState});

  @override
  State<RescuerDirectoryScreen> createState() => _RescuerDirectoryScreenState();
}

class _RescuerDirectoryScreenState extends State<RescuerDirectoryScreen> {
  String _query = '';
  bool _loadingLocation = false;

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: widget.appState,
      builder: (context, _) {
        final loc = widget.appState.currentLocation;
        final list = widget.appState.demoRescuers.where((r) {
          if (_query.trim().isEmpty) return true;
          final q = _query.trim().toLowerCase();
          return r.city.toLowerCase().contains(q) ||
              r.district.toLowerCase().contains(q) ||
              r.state.toLowerCase().contains(q) ||
              r.organization.toLowerCase().contains(q) ||
              r.name.toLowerCase().contains(q);
        }).toList();

        if (loc != null && loc.hasCoordinates) {
          list.sort((a, b) {
            final da = (a.latitude != null && a.longitude != null)
                ? DistanceUtils.straightLineKm(
                    lat1: loc.latitude!,
                    lon1: loc.longitude!,
                    lat2: a.latitude!,
                    lon2: a.longitude!,
                  )
                : double.infinity;
            final db = (b.latitude != null && b.longitude != null)
                ? DistanceUtils.straightLineKm(
                    lat1: loc.latitude!,
                    lon1: loc.longitude!,
                    lat2: b.latitude!,
                    lon2: b.longitude!,
                  )
                : double.infinity;
            return da.compareTo(db);
          });
        }

        return Scaffold(
          appBar: AppBar(
            title: const Text('Snake Rescuer Discovery'),
            actions: [
              IconButton(
                tooltip: 'Saved Contacts',
                icon: const Icon(Icons.contacts_outlined),
                onPressed: () => Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) =>
                        SavedContactsScreen(appState: widget.appState),
                  ),
                ),
              ),
            ],
          ),
          body: ListView(
            padding: const EdgeInsets.all(14),
            children: [
              const SafetyBanner(
                title: 'Demonstration Directory Notice',
                message:
                    'Bundled rescuer entries are clearly labelled demonstration records with calling disabled. '
                    'Add your own verified local forest department or rescuer contacts in Saved Contacts.',
                icon: Icons.info_outline,
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: Text(
                      loc == null
                          ? 'Location: Not requested (manual search available)'
                          : 'Location: ${loc.label}',
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                  ),
                  OutlinedButton.icon(
                    onPressed: _loadingLocation
                        ? null
                        : () async {
                            setState(() => _loadingLocation = true);
                            await widget.appState.refreshLocation();
                            if (mounted) {
                              setState(() => _loadingLocation = false);
                            }
                          },
                    icon: const Icon(Icons.my_location),
                    label: Text(_loadingLocation ? 'Locating...' : 'Use GPS'),
                  ),
                ],
              ),
              if (loc?.error != null) ...[
                const SizedBox(height: 6),
                Text(
                  loc!.error!,
                  style: TextStyle(
                    color: Theme.of(context).colorScheme.error,
                    fontSize: 12,
                  ),
                ),
              ],
              const SizedBox(height: 10),
              TextField(
                decoration: const InputDecoration(
                  prefixIcon: Icon(Icons.search),
                  hintText: 'Search by city, district, state, or organization...',
                ),
                onChanged: (v) => setState(() => _query = v),
              ),
              const SizedBox(height: 12),
              if (list.isEmpty)
                const Center(
                  child: Padding(
                    padding: EdgeInsets.all(24),
                    child: Text('No matching rescuer records found.'),
                  ),
                )
              else
                ...list.map((r) {
                  String distLabel = 'Straight-line distance unavailable';
                  if (loc != null &&
                      loc.hasCoordinates &&
                      r.latitude != null &&
                      r.longitude != null) {
                    final km = DistanceUtils.straightLineKm(
                      lat1: loc.latitude!,
                      lon1: loc.longitude!,
                      lat2: r.latitude!,
                      lon2: r.longitude!,
                    );
                    distLabel =
                        '~${km.toStringAsFixed(1)} km (straight-line, not driving distance)';
                  }
                  return Card(
                    child: ListTile(
                      leading: const Icon(Icons.support_agent),
                      title: Text(r.name),
                      subtitle: Text(
                        '${r.organization}\n${r.city}, ${r.state} • $distLabel',
                      ),
                      isThreeLine: true,
                      trailing: const Icon(Icons.chevron_right),
                      onTap: () => Navigator.of(context).push(
                        MaterialPageRoute<void>(
                          builder: (_) => RescuerDetailScreen(
                            appState: widget.appState,
                            rescuer: r,
                          ),
                        ),
                      ),
                    ),
                  );
                }),
            ],
          ),
        );
      },
    );
  }
}
