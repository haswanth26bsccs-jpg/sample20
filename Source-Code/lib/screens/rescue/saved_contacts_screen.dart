import 'package:flutter/material.dart';
import '../../core/utils/validators.dart';
import '../../services/launcher_service.dart';
import '../../state/app_state.dart';

class SavedContactsScreen extends StatelessWidget {
  final AppState appState;

  const SavedContactsScreen({super.key, required this.appState});

  Future<void> _showAddDialog(BuildContext context) async {
    final formKey = GlobalKey<FormState>();
    final nameCtrl = TextEditingController();
    final roleCtrl = TextEditingController(text: 'Local Wildlife Rescuer');
    final phoneCtrl = TextEditingController();

    await showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Add Emergency / Rescuer Contact'),
        content: Form(
          key: formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextFormField(
                controller: nameCtrl,
                decoration: const InputDecoration(labelText: 'Name'),
                validator: Validators.validateName,
              ),
              const SizedBox(height: 8),
              TextFormField(
                controller: roleCtrl,
                decoration: const InputDecoration(labelText: 'Role / Relation'),
                validator: (v) => Validators.validateRequiredText(v, 'Role'),
              ),
              const SizedBox(height: 8),
              TextFormField(
                controller: phoneCtrl,
                keyboardType: TextInputType.phone,
                decoration: const InputDecoration(labelText: 'Phone Number'),
                validator: Validators.validatePhone,
              ),
            ],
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
              await appState.addEmergencyContact(
                name: nameCtrl.text,
                role: roleCtrl.text,
                phone: phoneCtrl.text,
              );
              if (ctx.mounted) Navigator.pop(ctx);
            },
            child: const Text('Save'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: appState,
      builder: (context, _) {
        final contacts = appState.userContacts;
        return Scaffold(
          appBar: AppBar(title: const Text('Saved Emergency Contacts')),
          floatingActionButton: FloatingActionButton.extended(
            onPressed: () => _showAddDialog(context),
            icon: const Icon(Icons.add),
            label: const Text('Add Contact'),
          ),
          body: contacts.isEmpty
              ? const Center(
                  child: Text('No saved contacts yet. Tap Add Contact.'),
                )
              : ListView.builder(
                  itemCount: contacts.length,
                  itemBuilder: (context, index) {
                    final c = contacts[index];
                    return Card(
                      margin: const EdgeInsets.symmetric(
                          horizontal: 12, vertical: 6),
                      child: ListTile(
                        title: Text(c.name),
                        subtitle: Text('${c.role} • ${c.phone}'),
                        trailing: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            IconButton(
                              tooltip: 'Call',
                              icon: const Icon(Icons.call),
                              onPressed: () =>
                                  LauncherService.dialNumber(c.phone),
                            ),
                            IconButton(
                              tooltip: 'Delete',
                              icon: const Icon(Icons.delete_outline),
                              onPressed: () =>
                                  appState.deleteEmergencyContact(c.id),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
        );
      },
    );
  }
}
