import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import '../../core/constants/app_constants.dart';
import '../../services/identification_service.dart';
import '../../state/app_state.dart';
import '../../widgets/safety_banner.dart';
import 'identification_history_screen.dart';
import 'identification_result_screen.dart';
import 'image_preview_screen.dart';

class IdentifyScreen extends StatefulWidget {
  final AppState appState;

  const IdentifyScreen({super.key, required this.appState});

  @override
  State<IdentifyScreen> createState() => _IdentifyScreenState();
}

class _IdentifyScreenState extends State<IdentifyScreen> {
  final ImagePicker _picker = ImagePicker();
  String? _selectedImagePath;
  bool _isAnalyzing = false;
  bool _cancelled = false;

  Future<void> _pickImage(ImageSource source) async {
    if (source == ImageSource.camera) {
      final proceed = await showDialog<bool>(
        context: context,
        builder: (ctx) => AlertDialog(
          title: const Text('Safety Warning Before Camera'),
          content: const Text(
            '• Do NOT approach a snake to get a better photo.\n'
            '• Do NOT touch, capture, move, or provoke the snake.\n'
            '• Never put yourself at risk for identification.\n'
            '• Use an existing photo whenever possible.',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx, false),
              child: const Text('Cancel'),
            ),
            FilledButton(
              onPressed: () => Navigator.pop(ctx, true),
              child: const Text('I Am at a Safe Distance'),
            ),
          ],
        ),
      );
      if (proceed != true) return;
    }

    try {
      final file = await _picker.pickImage(
        source: source,
        maxWidth: 1280,
        imageQuality: 85,
      );
      if (file == null || !mounted) return;
      await Navigator.of(context).push(
        MaterialPageRoute<void>(
          builder: (_) => ImagePreviewScreen(
            appState: widget.appState,
            imageFile: file,
            onReplace: () => _picker.pickImage(
              source: source,
              maxWidth: 1280,
              imageQuality: 85,
            ),
          ),
        ),
      );
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Image selection unavailable: $e')),
      );
    }
  }

  Future<void> _submit({String? demoSampleId}) async {
    setState(() {
      _isAnalyzing = true;
      _cancelled = false;
    });

    final record = await widget.appState.runIdentification(
      imagePath: _selectedImagePath,
      demoSampleId: demoSampleId,
    );

    if (!mounted || _cancelled) return;
    setState(() => _isAnalyzing = false);

    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => IdentificationResultScreen(
          appState: widget.appState,
          record: record,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Identify a Snake'),
        actions: [
          IconButton(
            tooltip: 'Identification History',
            icon: const Icon(Icons.history),
            onPressed: () => Navigator.of(context).push(
              MaterialPageRoute<void>(
                builder: (_) =>
                    IdentificationHistoryScreen(appState: widget.appState),
              ),
            ),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const SafetyBanner(
            title: 'Safety First — Never Approach a Snake',
            message: AppConstants.aiLimitationWarning,
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: FilledButton.icon(
                  onPressed:
                      _isAnalyzing ? null : () => _pickImage(ImageSource.gallery),
                  icon: const Icon(Icons.photo_library_outlined),
                  label: const Text('Upload Photo'),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: OutlinedButton.icon(
                  onPressed:
                      _isAnalyzing ? null : () => _pickImage(ImageSource.camera),
                  icon: const Icon(Icons.camera_alt_outlined),
                  label: const Text('Use Camera'),
                ),
              ),
            ],
          ),
          if (_selectedImagePath != null) ...[
            const SizedBox(height: 12),
            Card(
              child: ListTile(
                leading: const Icon(Icons.image),
                title: const Text('Selected Image Ready'),
                subtitle: Text(_selectedImagePath!),
                trailing: IconButton(
                  tooltip: 'Remove image',
                  icon: const Icon(Icons.close),
                  onPressed: () => setState(() => _selectedImagePath = null),
                ),
              ),
            ),
            const SizedBox(height: 8),
            FilledButton(
              onPressed: _isAnalyzing ? null : () => _submit(),
              child: const Text('Submit Selected Photo'),
            ),
          ],
          if (_isAnalyzing) ...[
            const SizedBox(height: 16),
            const Center(child: CircularProgressIndicator()),
            const SizedBox(height: 8),
            TextButton(
              onPressed: () => setState(() {
                _cancelled = true;
                _isAnalyzing = false;
              }),
              child: const Text('Cancel Request'),
            ),
          ],
          const SizedBox(height: 20),
          Text(
            'Labelled Demonstration Mode',
            style: Theme.of(context)
                .textTheme
                .titleMedium
                ?.copyWith(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 4),
          const Text(
            'No live ML model is bundled. Arbitrary uploads return an honest Unavailable/Inconclusive result. '
            'Select a predefined demonstration sample below to preview the workflow:',
          ),
          const SizedBox(height: 8),
          ...IdentificationService.demoSamples.map(
            (sample) => Card(
              child: ListTile(
                leading: const Icon(Icons.science_outlined),
                title: Text(sample.title),
                subtitle: Text(sample.subtitle),
                trailing: const Icon(Icons.play_arrow),
                onTap: _isAnalyzing
                    ? null
                    : () => _submit(demoSampleId: sample.id),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
