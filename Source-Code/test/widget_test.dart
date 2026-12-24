import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:snakesafe/app.dart';
import 'package:snakesafe/core/utils/crypto_utils.dart';
import 'package:snakesafe/core/utils/distance_utils.dart';
import 'package:snakesafe/core/utils/validators.dart';
import 'package:snakesafe/data/repositories/storage_repository.dart';
import 'package:snakesafe/models/models.dart';
import 'package:snakesafe/services/identification_service.dart';
import 'package:snakesafe/state/app_state.dart';

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  test('CryptoUtils hashes and verifies salted passwords', () {
    final salt = CryptoUtils.generateSalt();
    final hash = CryptoUtils.hashPassword('SafeSnake#1', salt);
    expect(hash, isNot('SafeSnake#1'));
    expect(CryptoUtils.verifyPassword('SafeSnake#1', salt, hash), isTrue);
    expect(CryptoUtils.verifyPassword('WrongPass', salt, hash), isFalse);
  });

  test('Validators reject invalid inputs and accept valid ones', () {
    expect(Validators.validateEmail('bad'), isNotNull);
    expect(Validators.validateEmail('user@example.com'), isNull);
    expect(Validators.validatePassword('123'), isNotNull);
    expect(Validators.validatePassword('123456'), isNull);
    expect(Validators.validatePhone('1'), isNotNull);
    expect(Validators.validatePhone('112'), isNull);
  });

  test('DistanceUtils computes straight-line km accurately', () {
    final km = DistanceUtils.straightLineKm(
      lat1: 13.0827,
      lon1: 80.2707,
      lat2: 12.9716,
      lon2: 77.5946,
    );
    expect(km, greaterThan(280));
    expect(km, lessThan(310));
  });

  test('IdentificationService never fabricates predictions for arbitrary photos',
      () async {
    final service = IdentificationService();
    final arbitrary = await service.identifyImage(
      userId: 'guest',
      imagePath: '/tmp/unknown_photo.jpg',
    );
    expect(arbitrary.status, IdentificationStatus.unavailable);
    expect(arbitrary.possibleSpeciesId, isNull);
    expect(arbitrary.isDemo, isFalse);

    final demo = await service.identifyImage(
      userId: 'guest',
      demoSampleId: 'demo_cobra',
    );
    expect(demo.status, IdentificationStatus.demoIdentified);
    expect(demo.isDemo, isTrue);
    expect(demo.possibleSpeciesId, 'indian_cobra');
  });

  test('AppState supports registration, duplicate prevention, and data isolation',
      () async {
    final repo = await StorageRepository.init();
    final state = AppState(repo);
    await state.initialize();

    final err1 = await state.register(
      name: 'Asha',
      email: 'asha@example.com',
      password: 'password123',
    );
    expect(err1, isNull);
    expect(state.isGuest, isFalse);

    final dup = await state.register(
      name: 'Asha 2',
      email: 'asha@example.com',
      password: 'password123',
    );
    expect(dup, isNotNull);

    await state.addEmergencyContact(
      name: 'Forest Office',
      role: 'Authority',
      phone: '112',
    );
    expect(state.userContacts.length, 1);

    await state.runIdentification(demoSampleId: 'demo_krait');
    expect(state.userIdHistory.length, 1);

    // Resetting demo data keeps user contacts intact.
    await state.resetDemoDataOnly();
    expect(state.userIdHistory, isEmpty);
    expect(state.userContacts.length, 1);
  });

  testWidgets('App launches and exposes emergency access without login',
      (tester) async {
    final repo = await StorageRepository.init();
    final state = AppState(repo);
    await tester.pumpWidget(SnakeSafeApp(appState: state));
    await tester.pumpAndSettle();

    expect(find.text('Immediate Emergency Assistance (112)'), findsOneWidget);
    expect(find.text('Continue as Guest'), findsOneWidget);

    await tester.tap(find.text('Continue as Guest'));
    await tester.pumpAndSettle();

    expect(find.text('Emergency (112)'), findsOneWidget);
    expect(find.text('First Aid'), findsOneWidget);
  });
}
