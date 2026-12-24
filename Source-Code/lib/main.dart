import 'package:flutter/material.dart';
import 'app.dart';
import 'data/repositories/storage_repository.dart';
import 'state/app_state.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final storage = await StorageRepository.init();
  final appState = AppState(storage);
  runApp(SnakeSafeApp(appState: appState));
}
