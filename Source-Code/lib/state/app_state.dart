import 'package:flutter/material.dart';
import '../core/utils/crypto_utils.dart';
import '../data/bundled/bundled_education.dart';
import '../data/bundled/bundled_rescuers.dart';
import '../data/bundled/bundled_species.dart';
import '../data/repositories/storage_repository.dart';
import '../models/models.dart';
import '../services/identification_service.dart';
import '../services/location_service.dart';

class AppState extends ChangeNotifier {
  final StorageRepository _storage;
  final IdentificationService _idService = IdentificationService();
  final LocationService _locationService = LocationService();

  UserAccount _currentUser = UserAccount.guest();
  UserPreferences _preferences = const UserPreferences();
  List<UserAccount> _accounts = [];
  List<IdentificationRecord> _idHistory = [];
  List<EncounterReport> _reports = [];
  List<EmergencyContact> _contacts = [];
  List<RescueRequest> _rescueRequests = [];
  List<String> _bookmarks = [];
  List<String> _recentSpecies = [];
  LocationResult? _currentLocation;
  bool _isOnline = true;
  int _selectedTabIndex = 0;

  AppState(this._storage);

  UserAccount get currentUser => _currentUser;
  UserPreferences get preferences => _preferences;
  bool get isGuest => _currentUser.isGuest;
  bool get isOnline => _isOnline;
  int get selectedTabIndex => _selectedTabIndex;
  LocationResult? get currentLocation => _currentLocation;
  List<SnakeSpecies> get allSpecies => bundledSpeciesList;
  List<RescuerRecord> get demoRescuers => bundledDemoRescuers;

  List<IdentificationRecord> get userIdHistory => _idHistory
      .where((r) => r.userId == _currentUser.id)
      .toList()
    ..sort((a, b) => b.timestamp.compareTo(a.timestamp));

  List<EncounterReport> get userReports => _reports
      .where((r) => r.userId == _currentUser.id)
      .toList()
    ..sort((a, b) => b.encounterAt.compareTo(a.encounterAt));

  List<EmergencyContact> get userContacts =>
      _contacts.where((c) => c.userId == _currentUser.id).toList();

  List<RescueRequest> get userRescueRequests => _rescueRequests
      .where((r) => r.userId == _currentUser.id)
      .toList()
    ..sort((a, b) => b.createdAt.compareTo(a.createdAt));

  List<String> get bookmarks => _bookmarks;
  List<String> get recentSpecies => _recentSpecies;

  String get dailyTip {
    final idx = DateTime.now().day % bundledDailySafetyTips.length;
    return bundledDailySafetyTips[idx];
  }

  Future<void> initialize() async {
    _accounts = await _storage.loadAccounts();
    _preferences = _storage.loadPreferences();
    _idHistory = _storage.loadIdentificationHistory();
    _reports = _storage.loadReports();
    _contacts = _storage.loadContacts();
    _rescueRequests = _storage.loadRescueRequests();

    final activeId = _storage.loadActiveUserId();
    if (activeId != null && activeId != 'guest') {
      final match = _accounts.where((a) => a.id == activeId);
      if (match.isNotEmpty) {
        _currentUser = match.first;
      }
    }
    _loadUserScopedLists();
    notifyListeners();
  }

  void _loadUserScopedLists() {
    _bookmarks = _storage.loadBookmarks(_currentUser.id);
    _recentSpecies = _storage.loadRecentSpecies(_currentUser.id);
  }

  void setOnlineStatus(bool online) {
    _isOnline = online;
    notifyListeners();
  }

  void setTabIndex(int index) {
    _selectedTabIndex = index;
    notifyListeners();
  }

  Future<void> markOnboardingSeen() async {
    _preferences = _preferences.copyWith(onboardingSeen: true);
    await _storage.savePreferences(_preferences);
    notifyListeners();
  }

  Future<void> setThemeMode(ThemeMode mode) async {
    _preferences = _preferences.copyWith(themeMode: mode);
    await _storage.savePreferences(_preferences);
    notifyListeners();
  }

  Future<void> setLocale(String localeCode) async {
    _preferences = _preferences.copyWith(localeCode: localeCode);
    await _storage.savePreferences(_preferences);
    notifyListeners();
  }

  Future<void> setRetainImages(bool retain) async {
    _preferences = _preferences.copyWith(retainImages: retain);
    await _storage.savePreferences(_preferences);
    notifyListeners();
  }

  Future<String?> register({
    required String name,
    required String email,
    required String password,
  }) async {
    final normalizedEmail = email.trim().toLowerCase();
    if (_accounts.any((a) => a.email.toLowerCase() == normalizedEmail)) {
      return 'An account with this email already exists.';
    }
    final salt = CryptoUtils.generateSalt();
    final hash = CryptoUtils.hashPassword(password, salt);
    final now = DateTime.now();
    final account = UserAccount(
      id: 'user_${now.microsecondsSinceEpoch}',
      name: name.trim(),
      email: normalizedEmail,
      passwordHash: hash,
      salt: salt,
      isGuest: false,
      createdAt: now,
      updatedAt: now,
    );
    _accounts = [..._accounts, account];
    await _storage.saveAccounts(_accounts);
    _currentUser = account;
    await _storage.saveActiveUserId(account.id);
    _loadUserScopedLists();
    notifyListeners();
    return null;
  }

  Future<String?> login({
    required String email,
    required String password,
  }) async {
    final normalizedEmail = email.trim().toLowerCase();
    final match =
        _accounts.where((a) => a.email.toLowerCase() == normalizedEmail);
    if (match.isEmpty) {
      return 'No account found with that email.';
    }
    final account = match.first;
    if (!CryptoUtils.verifyPassword(password, account.salt, account.passwordHash)) {
      return 'Incorrect password.';
    }
    _currentUser = account;
    await _storage.saveActiveUserId(account.id);
    _loadUserScopedLists();
    notifyListeners();
    return null;
  }

  Future<void> continueAsGuest() async {
    _currentUser = UserAccount.guest();
    await _storage.saveActiveUserId('guest');
    _loadUserScopedLists();
    notifyListeners();
  }

  Future<void> logout() async {
    _currentUser = UserAccount.guest();
    await _storage.saveActiveUserId(null);
    _loadUserScopedLists();
    _selectedTabIndex = 0;
    notifyListeners();
  }

  Future<void> updateProfileName(String newName) async {
    if (_currentUser.isGuest) return;
    final updated = _currentUser.copyWith(name: newName.trim());
    _accounts =
        _accounts.map((a) => a.id == updated.id ? updated : a).toList();
    _currentUser = updated;
    await _storage.saveAccounts(_accounts);
    notifyListeners();
  }

  Future<String?> changePassword(String currentPwd, String newPwd) async {
    if (_currentUser.isGuest) return 'Guest accounts cannot change passwords.';
    if (!CryptoUtils.verifyPassword(
        currentPwd, _currentUser.salt, _currentUser.passwordHash)) {
      return 'Current password is incorrect.';
    }
    final newSalt = CryptoUtils.generateSalt();
    final newHash = CryptoUtils.hashPassword(newPwd, newSalt);
    final updated =
        _currentUser.copyWith(passwordHash: newHash, salt: newSalt);
    _accounts =
        _accounts.map((a) => a.id == updated.id ? updated : a).toList();
    _currentUser = updated;
    await _storage.saveAccounts(_accounts);
    notifyListeners();
    return null;
  }

  Future<void> deleteCurrentAccount() async {
    if (_currentUser.isGuest) return;
    final uid = _currentUser.id;
    _accounts.removeWhere((a) => a.id == uid);
    _idHistory.removeWhere((r) => r.userId == uid);
    _reports.removeWhere((r) => r.userId == uid);
    _contacts.removeWhere((c) => c.userId == uid);
    _rescueRequests.removeWhere((r) => r.userId == uid);
    await _storage.saveAccounts(_accounts);
    await _storage.saveIdentificationHistory(_idHistory);
    await _storage.saveReports(_reports);
    await _storage.saveContacts(_contacts);
    await _storage.saveRescueRequests(_rescueRequests);
    await logout();
  }

  Future<IdentificationRecord> runIdentification({
    String? imagePath,
    String? demoSampleId,
  }) async {
    final record = await _idService.identifyImage(
      userId: _currentUser.id,
      imagePath: _preferences.retainImages ? imagePath : null,
      demoSampleId: demoSampleId,
    );
    _idHistory = [record, ..._idHistory];
    await _storage.saveIdentificationHistory(_idHistory);
    notifyListeners();
    return record;
  }

  Future<void> deleteIdentificationRecord(String id) async {
    _idHistory.removeWhere((r) => r.id == id && r.userId == _currentUser.id);
    await _storage.saveIdentificationHistory(_idHistory);
    notifyListeners();
  }

  Future<void> clearIdentificationHistory() async {
    _idHistory.removeWhere((r) => r.userId == _currentUser.id);
    await _storage.saveIdentificationHistory(_idHistory);
    notifyListeners();
  }

  Future<void> toggleBookmark(String speciesId) async {
    if (_bookmarks.contains(speciesId)) {
      _bookmarks = _bookmarks.where((id) => id != speciesId).toList();
    } else {
      _bookmarks = [speciesId, ..._bookmarks];
    }
    await _storage.saveBookmarks(_currentUser.id, _bookmarks);
    notifyListeners();
  }

  Future<void> recordViewedSpecies(String speciesId) async {
    _recentSpecies = [
      speciesId,
      ..._recentSpecies.where((id) => id != speciesId),
    ].take(10).toList();
    await _storage.saveRecentSpecies(_currentUser.id, _recentSpecies);
    notifyListeners();
  }

  Future<void> addEmergencyContact({
    required String name,
    required String role,
    required String phone,
  }) async {
    final now = DateTime.now();
    final contact = EmergencyContact(
      id: 'contact_${now.microsecondsSinceEpoch}',
      userId: _currentUser.id,
      name: name.trim(),
      role: role.trim(),
      phone: phone.trim(),
      createdAt: now,
    );
    _contacts = [contact, ..._contacts];
    await _storage.saveContacts(_contacts);
    notifyListeners();
  }

  Future<void> deleteEmergencyContact(String id) async {
    _contacts.removeWhere((c) => c.id == id && c.userId == _currentUser.id);
    await _storage.saveContacts(_contacts);
    notifyListeners();
  }

  Future<void> addEncounterReport(EncounterReport report) async {
    _reports = [report, ..._reports];
    await _storage.saveReports(_reports);
    notifyListeners();
  }

  Future<void> updateEncounterReport(EncounterReport updated) async {
    _reports =
        _reports.map((r) => r.id == updated.id ? updated : r).toList();
    await _storage.saveReports(_reports);
    notifyListeners();
  }

  Future<void> deleteEncounterReport(String id) async {
    _reports.removeWhere((r) => r.id == id && r.userId == _currentUser.id);
    await _storage.saveReports(_reports);
    notifyListeners();
  }

  Future<void> createRescueRequest(RescueRequest req) async {
    _rescueRequests = [req, ..._rescueRequests];
    await _storage.saveRescueRequests(_rescueRequests);
    notifyListeners();
  }

  Future<void> updateRescueRequestStatus(
      String id, RescueRequestStatus status) async {
    _rescueRequests = _rescueRequests
        .map((r) => r.id == id ? r.copyWith(status: status) : r)
        .toList();
    await _storage.saveRescueRequests(_rescueRequests);
    notifyListeners();
  }

  Future<LocationResult> refreshLocation() async {
    _currentLocation = await _locationService.getCurrentForegroundLocation();
    notifyListeners();
    return _currentLocation!;
  }

  Future<void> resetDemoDataOnly() async {
    _idHistory.removeWhere((r) => r.isDemo && r.userId == _currentUser.id);
    await _storage.saveIdentificationHistory(_idHistory);
    notifyListeners();
  }
}
