import 'package:flutter/material.dart';
import '../../models/models.dart';
import '../../state/app_state.dart';
import 'identification_result_screen.dart';

class IdentificationHistoryScreen extends StatefulWidget {
  final AppState appState;

  const IdentificationHistoryScreen({super.key, required this.appState});

  @override
  State<IdentificationHistoryScreen> createState() =>
      _IdentificationHistoryScreenState();
}

class _IdentificationHistoryScreenState
    extends State<IdentificationHistoryScreen> {
  String _query = '';

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: widget.appState,
      builder: (context, _) {
        final items = widget.appState.userIdHistory.where((r) {
          if (_query.isEmpty) return true;
          final q = _query.toLowerCase();
          return (r.possibleSpeciesId ?? 'inconclusive').toLowerCase().contains(q) ||
              (r.modelNote ?? '').toLowerCase().contains(q);
        }).toList();

        return Scaffold(
          appBar: AppBar(
            title: const Text('Identification History'),
            actions: [
              if (items.isNotEmpty)
                IconButton(
                  tooltip: 'Clear history',
                  icon: const Icon(Icons.delete_sweep_outlined),
                  onPressed: () async {
                    final confirm = await showDialog<bool>(
                      context: context,
                      builder: (ctx) => AlertDialog(
                        title: const Text('Clear Identification History?'),
                        content: const Text(
                            'This will permanently remove all identification records for the current account.'),
                        actions: [
                          TextButton(
                            onPressed: () => Navigator.pop(ctx, false),
                            child: const Text('Cancel'),
                          ),
                          FilledButton(
                            onPressed: () => Navigator.pop(ctx, true),
                            child: const Text('Clear'),
                          ),
                        ],
                      ),
                    );
                    if (confirm == true) {
                      await widget.appState.clearIdentificationHistory();
                    }
                  },
                ),
            ],
          ),
          body: Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(12),
                child: TextField(
                  decoration: const InputDecoration(
                    prefixIcon: Icon(Icons.search),
                    hintText: 'Search history...',
                  ),
                  onChanged: (v) => setState(() => _query = v),
                ),
              ),
              Expanded(
                child: items.isEmpty
                    ? const Center(child: Text('No identification records found.'))
                    : ListView.builder(
                        itemCount: items.length,
                        itemBuilder: (context, index) {
                          final r = items[index];
                          return Card(
                            margin: const EdgeInsets.symmetric(
                                horizontal: 12, vertical: 6),
                            child: ListTile(
                              leading: Icon(
                                r.status == IdentificationStatus.demoIdentified
                                    ? Icons.science_outlined
                                    : Icons.help_outline,
                              ),
                              title: Text(r.possibleSpeciesId ?? 'Inconclusive'),
                              subtitle: Text(
                                '${r.isDemo ? '[DEMO] ' : ''}${r.timestamp.toLocal()}',
                              ),
                              trailing: IconButton(
                                tooltip: 'Delete record',
                                icon: const Icon(Icons.delete_outline),
                                onPressed: () => widget.appState
                                    .deleteIdentificationRecord(r.id),
                              ),
                              onTap: () => Navigator.of(context).push(
                                MaterialPageRoute<void>(
                                  builder: (_) => IdentificationResultScreen(
                                    appState: widget.appState,
                                    record: r,
                                  ),
                                ),
                              ),
                            ),
                          );
                        },
                      ),
              ),
            ],
          ),
        );
      },
    );
  }
}
