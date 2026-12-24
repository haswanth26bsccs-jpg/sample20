import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../core/utils/validators.dart';
import '../../models/models.dart';
import '../../state/app_state.dart';

class EncounterReportsScreen extends StatefulWidget {
  final AppState appState;

  const EncounterReportsScreen({super.key, required this.appState});

  @override
  State<EncounterReportsScreen> createState() => _EncounterReportsScreenState();
}

class _EncounterReportsScreenState extends State<EncounterReportsScreen> {
  String _query = '';

  Future<void> _showReportForm({EncounterReport? existing}) async {
    final formKey = GlobalKey<FormState>();
    final locCtrl = TextEditingController(
      text: existing?.approximateLocation ??
          widget.appState.currentLocation?.label ??
          '',
    );
    final speciesCtrl =
        TextEditingController(text: existing?.possibleSpecies ?? 'Unknown');
    final descCtrl = TextEditingController(text: existing?.description ?? '');
    String category = existing?.category ?? 'Outdoor / Garden';
    bool rescueAttempted = existing?.rescueContactAttempted ?? false;

    await showDialog<void>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setDialogState) => AlertDialog(
          title: Text(existing == null
              ? 'New Private Encounter Report'
              : 'Edit Encounter Report'),
          content: SingleChildScrollView(
            child: Form(
              key: formKey,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TextFormField(
                    controller: locCtrl,
                    decoration: const InputDecoration(
                        labelText: 'Approximate Area / District'),
                    validator: (v) =>
                        Validators.validateRequiredText(v, 'Location'),
                  ),
                  const SizedBox(height: 8),
                  DropdownButtonFormField<String>(
                    initialValue: category,
                    decoration: const InputDecoration(labelText: 'Category'),
                    items: const [
                      DropdownMenuItem(
                          value: 'Inside House', child: Text('Inside House')),
                      DropdownMenuItem(
                          value: 'Outdoor / Garden',
                          child: Text('Outdoor / Garden')),
                      DropdownMenuItem(
                          value: 'Agricultural Land',
                          child: Text('Agricultural Land')),
                      DropdownMenuItem(
                          value: 'Road / Public Area',
                          child: Text('Road / Public Area')),
                    ],
                    onChanged: (v) {
                      if (v != null) setDialogState(() => category = v);
                    },
                  ),
                  const SizedBox(height: 8),
                  TextFormField(
                    controller: speciesCtrl,
                    decoration: const InputDecoration(
                        labelText: 'Possible Species (if known)'),
                  ),
                  const SizedBox(height: 8),
                  TextFormField(
                    controller: descCtrl,
                    maxLines: 3,
                    decoration: const InputDecoration(labelText: 'Notes'),
                  ),
                  CheckboxListTile(
                    contentPadding: EdgeInsets.zero,
                    value: rescueAttempted,
                    title: const Text('Rescuer contact attempted'),
                    onChanged: (v) =>
                        setDialogState(() => rescueAttempted = v ?? false),
                  ),
                ],
              ),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: const Text('Cancel'),
            ),
            FilledButton(
              onPressed: () async {
                if (!formKey.currentState!.validate()) return;
                final now = DateTime.now();
                if (existing == null) {
                  await widget.appState.addEncounterReport(
                    EncounterReport(
                      id: 'rep_${now.microsecondsSinceEpoch}',
                      userId: widget.appState.currentUser.id,
                      encounterAt: now,
                      approximateLocation: locCtrl.text.trim(),
                      category: category,
                      possibleSpecies: speciesCtrl.text.trim(),
                      identificationStatus: 'User Logged',
                      description: descCtrl.text.trim(),
                      rescueContactAttempted: rescueAttempted,
                      resolution: 'Saved Locally',
                      createdAt: now,
                      updatedAt: now,
                    ),
                  );
                } else {
                  await widget.appState.updateEncounterReport(
                    existing.copyWith(
                      approximateLocation: locCtrl.text.trim(),
                      category: category,
                      possibleSpecies: speciesCtrl.text.trim(),
                      description: descCtrl.text.trim(),
                      rescueContactAttempted: rescueAttempted,
                    ),
                  );
                }
                if (ctx.mounted) Navigator.pop(ctx);
              },
              child: const Text('Save Locally'),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: widget.appState,
      builder: (context, _) {
        final reports = widget.appState.userReports.where((r) {
          if (_query.isEmpty) return true;
          final q = _query.toLowerCase();
          return r.approximateLocation.toLowerCase().contains(q) ||
              r.category.toLowerCase().contains(q) ||
              r.possibleSpecies.toLowerCase().contains(q);
        }).toList();

        return Scaffold(
          appBar: AppBar(title: const Text('Private Encounter Reports')),
          floatingActionButton: FloatingActionButton.extended(
            onPressed: () => _showReportForm(),
            icon: const Icon(Icons.add),
            label: const Text('New Report'),
          ),
          body: Column(
            children: [
              const Padding(
                padding: EdgeInsets.fromLTRB(12, 12, 12, 4),
                child: Text(
                  'Reports are stored privately on your device only and are not automatically submitted to authorities.',
                  style: TextStyle(fontSize: 12),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(12),
                child: TextField(
                  decoration: const InputDecoration(
                    prefixIcon: Icon(Icons.search),
                    hintText: 'Search reports...',
                  ),
                  onChanged: (v) => setState(() => _query = v),
                ),
              ),
              Expanded(
                child: reports.isEmpty
                    ? const Center(child: Text('No encounter reports saved.'))
                    : ListView.builder(
                        itemCount: reports.length,
                        itemBuilder: (context, index) {
                          final r = reports[index];
                          return Card(
                            margin: const EdgeInsets.symmetric(
                                horizontal: 12, vertical: 6),
                            child: ListTile(
                              title: Text(
                                  '${r.category} • ${r.approximateLocation}'),
                              subtitle: Text(
                                  'Species: ${r.possibleSpecies}\n${r.description}'),
                              isThreeLine: true,
                              trailing: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  IconButton(
                                    tooltip: 'Copy Report Summary',
                                    icon: const Icon(Icons.copy_outlined),
                                    onPressed: () async {
                                      final text =
                                          'SnakeSafe Encounter Report\n'
                                          'Category: ${r.category}\n'
                                          'Area: ${r.approximateLocation}\n'
                                          'Possible Species: ${r.possibleSpecies}\n'
                                          'Notes: ${r.description}';
                                      await Clipboard.setData(
                                          ClipboardData(text: text));
                                      if (context.mounted) {
                                        ScaffoldMessenger.of(context)
                                            .showSnackBar(
                                          const SnackBar(
                                              content: Text(
                                                  'Report summary copied.')),
                                        );
                                      }
                                    },
                                  ),
                                  IconButton(
                                    tooltip: 'Edit',
                                    icon: const Icon(Icons.edit_outlined),
                                    onPressed: () =>
                                        _showReportForm(existing: r),
                                  ),
                                  IconButton(
                                    tooltip: 'Delete',
                                    icon: const Icon(Icons.delete_outline),
                                    onPressed: () => widget.appState
                                        .deleteEncounterReport(r.id),
                                  ),
                                ],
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
