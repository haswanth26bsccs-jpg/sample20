import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../../core/constants/app_constants.dart';
import '../../models/models.dart';

/// Local offline-first repository backed by SharedPreferences with schema versioning.
class StorageRepository {
  static const String _keySchema = 'snakesafe_schema_version';
  static const String _keyAccounts = 'snakesafe_accounts';
  static const String _keyActiveUserId = 'snakesafe_active_user_id';
  static const String _keyPrefs = 'snakesafe_prefs';
  static const String _keyIdHistory = 'snakesafe_id_history';
  static const String _keyReports = 'snakesafe_reports';
  static const String _keyContacts = 'snakesafe_contacts';
  static const String _keyBookmarks = 'snakesafe_bookmarks';
  static const String _keyRecentSpecies = 'snakesafe_recent_species';
  static const String _keyRescueRequests = 'snakesafe_rescue_requests';

  final SharedPreferences _prefs;

  StorageRepository(this._prefs);

  static Future<StorageRepository> init() async {
    final prefs = await SharedPreferences.getInstance();
    final repo = StorageRepository(prefs);
    await repo._ensureSchema();
    return repo;
  }

  Future<void> _ensureSchema() async {
    final current = _prefs.getInt(_keySchema);
    if (current == null) {
      await _prefs.setInt(_keySchema, AppConstants.schemaVersion);
    }
  }

  List<T> _readList<T>(
    String key,
    T Function(Map<String, dynamic>) fromJson,
  ) {
    final raw = _prefs.getString(key);
    if (raw == null || raw.isEmpty) return <T>[];
    try {
      final decoded = jsonDecode(raw) as List<dynamic>;
      return decoded
          .whereType<Map<String, dynamic>>()
          .map(fromJson)
          .toList();
    } catch (_) {
      return <T>[];
    }
  }

  Future<void> _writeList<T>(
    String key,
    List<T> items,
    Map<String, dynamic> Function(T) toJson,
  ) async {
    final encoded = jsonEncode(items.map(toJson).toList());
    await _prefs.setString(key, encoded);
  }

  Future<List<UserAccount>> loadAccounts() async =>
      _readList(_keyAccounts, UserAccount.fromJson);

  Future<void> saveAccounts(List<UserAccount> accounts) =>
      _writeList(_keyAccounts, accounts, (a) => a.toJson());

  String? loadActiveUserId() => _prefs.getString(_keyActiveUserId);

  Future<void> saveActiveUserId(String? userId) async {
    if (userId == null) {
      await _prefs.remove(_keyActiveUserId);
    } else {
      await _prefs.setString(_keyActiveUserId, userId);
    }
  }

  UserPreferences loadPreferences() {
    final raw = _prefs.getString(_keyPrefs);
    if (raw == null || raw.isEmpty) return const UserPreferences();
    try {
      return UserPreferences.fromJson(jsonDecode(raw) as Map<String, dynamic>);
    } catch (_) {
      return const UserPreferences();
    }
  }

  Future<void> savePreferences(UserPreferences prefs) =>
      _prefs.setString(_keyPrefs, jsonEncode(prefs.toJson()));

  List<IdentificationRecord> loadIdentificationHistory() =>
      _readList(_keyIdHistory, IdentificationRecord.fromJson);

  Future<void> saveIdentificationHistory(List<IdentificationRecord> items) =>
      _writeList(_keyIdHistory, items, (i) => i.toJson());

  List<EncounterReport> loadReports() =>
      _readList(_keyReports, EncounterReport.fromJson);

  Future<void> saveReports(List<EncounterReport> items) =>
      _writeList(_keyReports, items, (i) => i.toJson());

  List<EmergencyContact> loadContacts() =>
      _readList(_keyContacts, EmergencyContact.fromJson);

  Future<void> saveContacts(List<EmergencyContact> items) =>
      _writeList(_keyContacts, items, (i) => i.toJson());

  List<RescueRequest> loadRescueRequests() =>
      _readList(_keyRescueRequests, RescueRequest.fromJson);

  Future<void> saveRescueRequests(List<RescueRequest> items) =>
      _writeList(_keyRescueRequests, items, (i) => i.toJson());

  List<String> loadBookmarks(String userId) =>
      _prefs.getStringList('${_keyBookmarks}_$userId') ?? <String>[];

  Future<void> saveBookmarks(String userId, List<String> ids) =>
      _prefs.setStringList('${_keyBookmarks}_$userId', ids);

  List<String> loadRecentSpecies(String userId) =>
      _prefs.getStringList('${_keyRecentSpecies}_$userId') ?? <String>[];

  Future<void> saveRecentSpecies(String userId, List<String> ids) =>
      _prefs.setStringList('${_keyRecentSpecies}_$userId', ids);
}
