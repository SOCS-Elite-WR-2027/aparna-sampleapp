import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/pet_type.dart';
import '../models/scan_record.dart';

class PreferencesService {
  static const String _keySelectedPets = 'selected_pets';
  static const String _keyFavorites = 'favorite_plant_ids';
  static const String _keyScanHistory = 'scan_history';
  static const String _keyDarkMode = 'dark_mode';
  static const String _keyApiKey = 'plantnet_api_key';

  Future<Set<PetType>> loadSelectedPets() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getStringList(_keySelectedPets);
    if (raw == null || raw.isEmpty) {
      return {PetType.dog, PetType.cat};
    }
    return raw.map(PetType.fromKey).toSet();
  }

  Future<void> saveSelectedPets(Set<PetType> pets) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(
      _keySelectedPets,
      pets.map((p) => p.name).toList(),
    );
  }

  Future<Set<String>> loadFavorites() async {
    final prefs = await SharedPreferences.getInstance();
    return (prefs.getStringList(_keyFavorites) ?? const []).toSet();
  }

  Future<void> saveFavorites(Set<String> favorites) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(_keyFavorites, favorites.toList());
  }

  Future<List<ScanRecord>> loadScanHistory() async {
    final prefs = await SharedPreferences.getInstance();
    final rawList = prefs.getStringList(_keyScanHistory) ?? const [];
    final records = <ScanRecord>[];
    for (final raw in rawList) {
      try {
        final decoded = jsonDecode(raw) as Map<String, dynamic>;
        records.add(ScanRecord.fromJson(decoded));
      } catch (_) {
        // Ignore corrupted history entries rather than crashing.
      }
    }
    return records;
  }

  Future<void> saveScanHistory(List<ScanRecord> records) async {
    final prefs = await SharedPreferences.getInstance();
    final encoded = records.map((r) => jsonEncode(r.toJson())).toList();
    await prefs.setStringList(_keyScanHistory, encoded);
  }

  Future<bool> loadDarkMode() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_keyDarkMode) ?? false;
  }

  Future<void> saveDarkMode(bool enabled) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_keyDarkMode, enabled);
  }

  Future<String> loadApiKey() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_keyApiKey) ?? '';
  }

  Future<void> saveApiKey(String key) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_keyApiKey, key.trim());
  }
}
