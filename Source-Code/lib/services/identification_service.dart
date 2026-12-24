import '../models/models.dart';

class DemoSamplePhoto {
  final String id;
  final String title;
  final String subtitle;
  final String possibleSpeciesId;
  final List<String> alternativeSpeciesIds;
  final String note;

  const DemoSamplePhoto({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.possibleSpeciesId,
    required this.alternativeSpeciesIds,
    required this.note,
  });
}

/// Extensible snake identification service.
/// When no trained model weights or live API credentials are configured,
/// arbitrary user photos honestly return an inconclusive/unavailable result,
/// while predefined demonstration samples return clearly labelled demo outputs.
class IdentificationService {
  static const List<DemoSamplePhoto> demoSamples = [
    DemoSamplePhoto(
      id: 'demo_cobra',
      title: 'Demo Sample 1 — Hooded Snake (Indian Cobra)',
      subtitle: 'Predefined demonstration sample (labelled demo)',
      possibleSpeciesId: 'indian_cobra',
      alternativeSpeciesIds: ['indian_rat_snake'],
      note:
          'Demonstration Mode: Predefined sample output. Do not use AI results to judge safety.',
    ),
    DemoSamplePhoto(
      id: 'demo_krait',
      title: 'Demo Sample 2 — Banded Nocturnal Snake (Common Krait)',
      subtitle: 'Predefined demonstration sample (labelled demo)',
      possibleSpeciesId: 'common_krait',
      alternativeSpeciesIds: ['common_wolf_snake'],
      note:
          'Demonstration Mode: Common Krait and Common Wolf Snake look similar. Treat as potentially dangerous.',
    ),
    DemoSamplePhoto(
      id: 'demo_rat_snake',
      title: 'Demo Sample 3 — Slender Diurnal Snake (Indian Rat Snake)',
      subtitle: 'Predefined demonstration sample (labelled demo)',
      possibleSpeciesId: 'indian_rat_snake',
      alternativeSpeciesIds: ['indian_cobra'],
      note:
          'Demonstration Mode: Even when a non-venomous species is suggested, never approach or handle a wild snake.',
    ),
  ];

  bool get isLiveModelConfigured => false;

  Future<IdentificationRecord> identifyImage({
    required String userId,
    String? imagePath,
    String? demoSampleId,
    bool isCancelled = false,
  }) async {
    await Future<void>.delayed(const Duration(milliseconds: 350));
    final now = DateTime.now();
    final id = 'id_${now.microsecondsSinceEpoch}';

    if (demoSampleId != null) {
      final sample = demoSamples.firstWhere(
        (s) => s.id == demoSampleId,
        orElse: () => demoSamples.first,
      );
      return IdentificationRecord(
        id: id,
        userId: userId,
        isDemo: true,
        demoSampleId: sample.id,
        status: IdentificationStatus.demoIdentified,
        possibleSpeciesId: sample.possibleSpeciesId,
        alternativeSpeciesIds: sample.alternativeSpeciesIds,
        modelNote: sample.note,
        timestamp: now,
      );
    }

    // Honest unavailable/inconclusive result for arbitrary user images when
    // no live model weights or API credentials are configured.
    return IdentificationRecord(
      id: id,
      userId: userId,
      imagePath: imagePath,
      isDemo: false,
      status: IdentificationStatus.unavailable,
      modelNote:
          'No live AI model weights or external identification API is configured in this prototype. '
          'Result is marked Inconclusive/Unavailable. Maintain a safe distance and contact an authorized rescuer.',
      timestamp: now,
    );
  }
}
