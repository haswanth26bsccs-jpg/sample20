import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import '../../core/constants/app_constants.dart';
import '../../state/app_state.dart';
import '../../widgets/safety_banner.dart';
import 'identification_result_screen.dart';

class ImagePreviewScreen extends StatefulWidget {
  final AppState appState;
  final XFile imageFile;
  final Future<XFile?> Function() onReplace;

  const ImagePreviewScreen({
    super.key,
    required this.appState,
    required this.imageFile,
    required this.onReplace,
  });

  @override
  State<ImagePreviewScreen> createState() => _ImagePreviewScreenState();
}

class _ImagePreviewScreenState extends State<ImagePreviewScreen> {
  late XFile _currentFile;
  Uint8List? _bytes;
  String? _validationError;
  bool _submitting = false;
  bool _cancelled = false;

  @override
  void initState() {
    super.initState();
    _currentFile = widget.imageFile;
    _loadAndValidate();
  }

  Future<void> _loadAndValidate() async {
    try {
      final data = await _currentFile.readAsBytes();
      final name = _currentFile.name.toLowerCase();
      final validExt = name.endsWith('.jpg') ||
          name.endsWith('.jpeg') ||
          name.endsWith('.png') ||
          name.endsWith('.webp') ||
          !name.contains('.');
      String? err;
      if (data.isEmpty) {
        err = 'The selected image file is empty.';
      } else if (data.lengthInBytes > 10 * 1024 * 1024) {
        err = 'Image exceeds 10 MB size limit. Please choose a smaller photo.';
      } else if (!validExt) {
        err = 'Unsupported image format. Please use JPEG or PNG.';
      }
      if (!mounted) return;
      setState(() {
        _bytes = data;
        _validationError = err;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() => _validationError = 'Unable to read image file: $e');
    }
  }

  Future<void> _submit() async {
    if (_validationError != null) return;
    setState(() {
      _submitting = true;
      _cancelled = false;
    });
    final record = await widget.appState.runIdentification(
      imagePath: _currentFile.path,
    );
    if (!mounted || _cancelled) return;
    setState(() => _submitting = false);
    Navigator.of(context).pushReplacement(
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
      appBar: AppBar(title: const Text('Preview Snake Photo')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const SafetyBanner(
            title: 'Identification Safety Reminder',
            message: AppConstants.aiLimitationWarning,
          ),
          const SizedBox(height: 14),
          if (_validationError != null)
            SafetyBanner(
              isEmergency: true,
              title: 'Invalid Image',
              message: _validationError!,
            )
          else if (_bytes != null)
            ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: Image.memory(
                _bytes!,
                height: 260,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            )
          else
            const SizedBox(
              height: 200,
              child: Center(child: CircularProgressIndicator()),
            ),
          const SizedBox(height: 14),
          Row(
            children: [
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: _submitting
                      ? null
                      : () async {
                          final next = await widget.onReplace();
                          if (next != null && mounted) {
                            setState(() {
                              _currentFile = next;
                              _bytes = null;
                              _validationError = null;
                            });
                            await _loadAndValidate();
                          }
                        },
                  icon: const Icon(Icons.swap_horiz),
                  label: const Text('Replace'),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: _submitting ? null : () => Navigator.pop(context),
                  icon: const Icon(Icons.delete_outline),
                  label: const Text('Remove'),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          if (_submitting) ...[
            const Center(child: CircularProgressIndicator()),
            const SizedBox(height: 8),
            TextButton(
              onPressed: () => setState(() {
                _cancelled = true;
                _submitting = false;
              }),
              child: const Text('Cancel Identification'),
            ),
          ] else
            FilledButton.icon(
              onPressed: _validationError == null && _bytes != null
                  ? _submit
                  : null,
              icon: const Icon(Icons.search),
              label: const Text('Submit for Identification'),
            ),
        ],
      ),
    );
  }
}
