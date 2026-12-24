import 'package:flutter/material.dart';
import '../../models/models.dart';
import '../../services/launcher_service.dart';
import '../../state/app_state.dart';
import '../../widgets/safety_banner.dart';

class RescuerDetailScreen extends StatefulWidget {
  final AppState appState;
  final RescuerRecord rescuer;

  const RescuerDetailScreen({
    super.key,
    required this.appState,
    required this.rescuer,
  });

  @override
  State<RescuerDetailScreen> createState() => _RescuerDetailScreenState();
}

class _RescuerDetailScreenState extends State<RescuerDetailScreen> {
  RescueRequestStatus _status = RescueRequestStatus.contactNotAttempted;

  Future<void> _logLocalRequest(RescueRequestStatus status) async {
    final now = DateTime.now();
    await widget.appState.createRescueRequest(
      RescueRequest(
        id: 'req_${now.microsecondsSinceEpoch}',
        userId: widget.appState.currentUser.id,
        rescuerId: widget.rescuer.id,
        rescuerName: widget.rescuer.name,
        approximateLocation:
            widget.appState.currentLocation?.label ?? widget.rescuer.city,
        category: 'Snake Encounter',
        description: 'Local user-tracked contact log',
        status: status,
        createdAt: now,
        updatedAt: now,
      ),
    );
    setState(() => _status = status);
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Local status recorded: ${status.label}')),
    );
  }

  @override
  Widget build(BuildContext context) {
    final r = widget.rescuer;
    return Scaffold(
      appBar: AppBar(title: Text(r.name)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          if (r.isDemo)
            const SafetyBanner(
              title: 'Demonstration Record — Calling Disabled',
              message:
                  'This is a fictional demonstration record. Real calling and SMS are disabled. '
                  'Never assume a rescue dispatch is confirmed without live verification.',
            ),
          const SizedBox(height: 12),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(r.organization,
                      style: Theme.of(context)
                          .textTheme
                          .titleMedium
                          ?.copyWith(fontWeight: FontWeight.bold)),
                  const SizedBox(height: 6),
                  Text('Service Area: ${r.serviceArea}'),
                  Text('Verification: ${r.verificationStatus}'),
                  Text('Source: ${r.source} (${r.lastVerifiedDate})'),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),
          FilledButton.icon(
            onPressed: r.isDemo
                ? null
                : () async {
                    await LauncherService.dialNumber(r.phone);
                    await _logLocalRequest(RescueRequestStatus.contactAttempted);
                  },
            icon: const Icon(Icons.call),
            label: Text(r.isDemo ? 'Call Disabled (Demo Record)' : 'Call Rescuer'),
          ),
          const SizedBox(height: 8),
          OutlinedButton.icon(
            onPressed: () =>
                LauncherService.openMapsQuery('${r.city} ${r.state} forest office'),
            icon: const Icon(Icons.map_outlined),
            label: const Text('Search Forest Authority in Maps'),
          ),
          const SizedBox(height: 16),
          Text('User-Reported Local Status: ${_status.label}',
              style: Theme.of(context).textTheme.titleSmall),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            children: RescueRequestStatus.values
                .map(
                  (s) => ChoiceChip(
                    label: Text(s.label),
                    selected: _status == s,
                    onSelected: (_) => _logLocalRequest(s),
                  ),
                )
                .toList(),
          ),
        ],
      ),
    );
  }
}
