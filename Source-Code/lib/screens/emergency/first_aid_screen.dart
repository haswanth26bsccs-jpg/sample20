import 'package:flutter/material.dart';
import '../../core/constants/app_constants.dart';
import '../../core/theme/app_theme.dart';
import '../../data/bundled/bundled_first_aid.dart';
import '../../services/launcher_service.dart';
import '../../state/app_state.dart';
import '../../widgets/safety_banner.dart';

class FirstAidScreen extends StatelessWidget {
  final AppState appState;

  const FirstAidScreen({super.key, required this.appState});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.emergency,
        foregroundColor: Colors.white,
        title: const Text('Snakebite First Aid (Offline)'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const SafetyBanner(
            isEmergency: true,
            title: 'Immediate Medical Care Required',
            message:
                'Call 112 and go to the nearest hospital immediately. Do not delay for species identification.',
          ),
          const SizedBox(height: 12),
          FilledButton.icon(
            style: FilledButton.styleFrom(
              backgroundColor: AppColors.emergency,
              foregroundColor: Colors.white,
            ),
            onPressed: () =>
                LauncherService.dialNumber(AppConstants.emergencyNumberIndia),
            icon: const Icon(Icons.call),
            label: const Text('Call Emergency Services (112)'),
          ),
          const SizedBox(height: 16),
          Text('DO — Recommended First Aid',
              style: Theme.of(context)
                  .textTheme
                  .titleMedium
                  ?.copyWith(fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          ...BundledFirstAid.doSteps.map(
            (step) => Card(
              child: ListTile(
                leading: const Icon(Icons.check_circle_outline,
                    color: AppColors.info),
                title: Text(step),
              ),
            ),
          ),
          const SizedBox(height: 16),
          Text('DO NOT — Dangerous Actions to Avoid',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: AppColors.emergency,
                  )),
          const SizedBox(height: 8),
          ...BundledFirstAid.doNotSteps.map(
            (step) => Card(
              child: ListTile(
                leading: const Icon(Icons.cancel_outlined,
                    color: AppColors.emergency),
                title: Text(step),
              ),
            ),
          ),
          const SizedBox(height: 16),
          const Text(
            'Sources: World Health Organization (WHO) Snakebite Envenoming Treatment Guidelines & NCDC India. '
            'Reviewed: ${AppConstants.medicalGuidanceReviewedDate}.',
            style: TextStyle(fontSize: 12),
          ),
        ],
      ),
    );
  }
}
