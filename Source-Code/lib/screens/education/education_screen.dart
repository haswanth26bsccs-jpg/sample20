import 'package:flutter/material.dart';
import '../../core/theme/app_theme.dart';
import 'quiz_screen.dart';

class EducationScreen extends StatelessWidget {
  const EducationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Wildlife Awareness & Prevention')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            child: ListTile(
              leading: const Icon(Icons.quiz_outlined, color: AppColors.primary),
              title: const Text('Interactive Snake Safety Quiz'),
              subtitle: const Text(
                  'Test your knowledge of safe encounter response and snakebite first aid.'),
              trailing: const Icon(Icons.chevron_right),
              onTap: () => Navigator.of(context).push(
                MaterialPageRoute<void>(builder: (_) => const QuizScreen()),
              ),
            ),
          ),
          const SizedBox(height: 12),
          const _EduCard(
            title: 'Ecological Importance of Snakes',
            body:
                'Snakes play a vital role in ecosystems and agriculture by naturally controlling rodent populations that damage crops and spread disease.',
          ),
          const _EduCard(
            title: 'Common Misconceptions',
            body:
                'Head shape, pupil shape, or color patterns cannot reliably distinguish venomous from harmless snakes. Snakes do not chase humans for revenge or drink milk.',
          ),
          const _EduCard(
            title: 'Practical Encounter Prevention',
            body:
                '• Keep yards and storage areas free of clutter and rodent attractants.\n'
                '• Wear closed footwear and use a torch when walking outdoors at night.\n'
                '• Never place bare hands into concealed spaces, holes, or tall grass.\n'
                '• Keep children and pets away from encountered snakes and call an authorized rescuer.',
          ),
        ],
      ),
    );
  }
}

class _EduCard extends StatelessWidget {
  final String title;
  final String body;

  const _EduCard({required this.title, required this.body});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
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
            const SizedBox(height: 6),
            Text(body),
          ],
        ),
      ),
    );
  }
}
