import 'package:flutter/material.dart';
import '../../core/constants/app_constants.dart';
import '../../services/launcher_service.dart';

class HelpSupportScreen extends StatelessWidget {
  const HelpSupportScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Help, Sources & Disclaimer')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Card(
            child: Padding(
              padding: EdgeInsets.all(14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Medical Disclaimer',
                      style: TextStyle(fontWeight: FontWeight.bold)),
                  SizedBox(height: 6),
                  Text(AppConstants.medicalDisclaimer),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),
          ListTile(
            leading: const Icon(Icons.open_in_new),
            title: const Text('WHO Snakebite Envenoming Treatment'),
            subtitle: const Text(AppConstants.whoSnakebiteReferenceUrl),
            onTap: () =>
                LauncherService.openWebUrl(AppConstants.whoSnakebiteReferenceUrl),
          ),
          ListTile(
            leading: const Icon(Icons.open_in_new),
            title: const Text('India National Emergency Number (112)'),
            subtitle: const Text(AppConstants.india112ReferenceUrl),
            onTap: () =>
                LauncherService.openWebUrl(AppConstants.india112ReferenceUrl),
          ),
          const ListTile(
            leading: Icon(Icons.info_outline),
            title: Text('Application Version'),
            subtitle: Text('${AppConstants.appName} v${AppConstants.appVersion}'),
          ),
        ],
      ),
    );
  }
}
