import 'package:flutter/material.dart';
import '../../core/constants/app_constants.dart';
import '../../core/theme/app_theme.dart';
import '../../state/app_state.dart';
import '../emergency/emergency_assistance_screen.dart';
import '../home/main_shell.dart';
import 'login_screen.dart';

class OnboardingScreen extends StatelessWidget {
  final AppState appState;

  const OnboardingScreen({super.key, required this.appState});

  Future<void> _enterAsGuest(BuildContext context) async {
    await appState.markOnboardingSeen();
    await appState.continueAsGuest();
    if (!context.mounted) return;
    Navigator.of(context).pushReplacement(
      MaterialPageRoute<void>(builder: (_) => MainShell(appState: appState)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Spacer(),
              const Icon(Icons.shield, size: 64, color: AppColors.primary),
              const SizedBox(height: 16),
              Text(
                AppConstants.appName,
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: AppColors.primary,
                    ),
              ),
              const SizedBox(height: 8),
              Text(
                AppConstants.tagline,
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.titleMedium,
              ),
              const SizedBox(height: 24),
              const _OnboardingPoint(
                icon: Icons.emergency,
                title: 'Emergency Access Without Login',
                subtitle:
                    'Call 112 and view WHO/NCDC-referenced snakebite first aid offline anytime.',
              ),
              const SizedBox(height: 12),
              const _OnboardingPoint(
                icon: Icons.camera_alt_outlined,
                title: 'Responsible Snake Identification',
                subtitle:
                    'Never approach a snake for a photo. Includes clearly labelled demo mode.',
              ),
              const SizedBox(height: 12),
              const _OnboardingPoint(
                icon: Icons.volunteer_activism_outlined,
                title: 'Protect Wildlife & Stay Safe',
                subtitle:
                    'Locate rescue resources, browse Indian snake species, and log private encounters.',
              ),
              const Spacer(),
              FilledButton.icon(
                style: FilledButton.styleFrom(
                  backgroundColor: AppColors.emergency,
                  foregroundColor: Colors.white,
                ),
                onPressed: () {
                  Navigator.of(context).push(
                    MaterialPageRoute<void>(
                      builder: (_) =>
                          EmergencyAssistanceScreen(appState: appState),
                    ),
                  );
                },
                icon: const Icon(Icons.call),
                label: const Text('Immediate Emergency Assistance (112)'),
              ),
              const SizedBox(height: 12),
              FilledButton(
                onPressed: () => _enterAsGuest(context),
                child: const Text('Continue as Guest'),
              ),
              const SizedBox(height: 8),
              OutlinedButton(
                onPressed: () async {
                  await appState.markOnboardingSeen();
                  if (!context.mounted) return;
                  Navigator.of(context).push(
                    MaterialPageRoute<void>(
                      builder: (_) => LoginScreen(appState: appState),
                    ),
                  );
                },
                child: const Text('Sign In / Create Local Account'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _OnboardingPoint extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;

  const _OnboardingPoint({
    required this.icon,
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, color: AppColors.secondary),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title,
                  style: Theme.of(context)
                      .textTheme
                      .titleSmall
                      ?.copyWith(fontWeight: FontWeight.bold)),
              Text(subtitle, style: Theme.of(context).textTheme.bodySmall),
            ],
          ),
        ),
      ],
    );
  }
}
