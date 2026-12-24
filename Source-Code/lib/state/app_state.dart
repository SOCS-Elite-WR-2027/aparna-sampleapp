import 'package:flutter/foundation.dart';
import '../data/plant_database.dart';
import '../models/pet_type.dart';
import '../models/plant.dart';
import '../models/scan_record.dart';
import '../models/toxicity_level.dart';
import '../services/preferences_service.dart';
import '../services/toxicity_service.dart';

class AppState extends ChangeNotifier {
  final PreferencesService _prefs;
  final ToxicityService toxicityService;

  Set<PetType> _selectedPets = {PetType.dog, PetType.cat};
  Set<String> _favoriteIds = {};
  List<ScanRecord> _scanHistory = [];
  bool _darkMode = false;
  String _apiKey = '';
  bool _loaded = false;

  AppState({
    PreferencesService? prefs,
    this.toxicityService = const ToxicityService(),
  }) : _prefs = prefs ?? PreferencesService();

  Set<PetType> get selectedPets => Set.unmodifiable(_selectedPets);
  Set<String> get favoriteIds => Set.unmodifiable(_favoriteIds);
  List<ScanRecord> get scanHistory => List.unmodifiable(_scanHistory);
  bool get darkMode => _darkMode;
  String get apiKey => _apiKey;
  bool get isLoaded => _loaded;

  List<Plant> get allPlants => PlantDatabase.plants;

  List<Plant> get favoritePlants =>
      PlantDatabase.plants.where((p) => _favoriteIds.contains(p.id)).toList();

  Future<void> load() async {
    _selectedPets = await _prefs.loadSelectedPets();
    _favoriteIds = await _prefs.loadFavorites();
    _scanHistory = await _prefs.loadScanHistory();
    _darkMode = await _prefs.loadDarkMode();
    _apiKey = await _prefs.loadApiKey();
    _loaded = true;
    notifyListeners();
  }

  Future<void> togglePet(PetType pet) async {
    final next = Set<PetType>.from(_selectedPets);
    if (next.contains(pet)) {
      if (next.length == 1) return; // Always keep at least one pet selected.
      next.remove(pet);
    } else {
      next.add(pet);
    }
    _selectedPets = next;
    notifyListeners();
    await _prefs.saveSelectedPets(_selectedPets);
  }

  Future<void> toggleFavorite(String plantId) async {
    final next = Set<String>.from(_favoriteIds);
    if (next.contains(plantId)) {
      next.remove(plantId);
    } else {
      next.add(plantId);
    }
    _favoriteIds = next;
    notifyListeners();
    await _prefs.saveFavorites(_favoriteIds);
  }

  bool isFavorite(String plantId) => _favoriteIds.contains(plantId);

  Future<void> addScanRecord(IdentificationCandidate candidate) async {
    final check = toxicityService.checkByName(
      candidate.matchedPlantId != null
          ? (PlantDatabase.findById(candidate.matchedPlantId!)?.commonName ??
              candidate.commonName)
          : candidate.scientificName,
    );

    final record = ScanRecord(
      id: DateTime.now().microsecondsSinceEpoch.toString(),
      plantName: check.matchedPlant?.commonName ?? candidate.commonName,
      scientificName: candidate.scientificName,
      confidence: candidate.confidence,
      timestamp: DateTime.now(),
      matchedPlantId: check.matchedPlant?.id,
      dogLevel: check.levelFor(PetType.dog),
      catLevel: check.levelFor(PetType.cat),
      birdLevel: check.levelFor(PetType.bird),
    );

    _scanHistory = [record, ..._scanHistory].take(50).toList();
    notifyListeners();
    await _prefs.saveScanHistory(_scanHistory);
  }

  Future<void> clearScanHistory() async {
    _scanHistory = [];
    notifyListeners();
    await _prefs.saveScanHistory(_scanHistory);
  }

  Future<void> clearFavorites() async {
    _favoriteIds = {};
    notifyListeners();
    await _prefs.saveFavorites(_favoriteIds);
  }

  Future<void> setDarkMode(bool enabled) async {
    _darkMode = enabled;
    notifyListeners();
    await _prefs.saveDarkMode(_darkMode);
  }

  Future<void> setApiKey(String key) async {
    _apiKey = key.trim();
    notifyListeners();
    await _prefs.saveApiKey(_apiKey);
  }

  /// Evaluates overall toxicity status across currently selected pets.
  /// Toxic takes precedence over Unknown, which takes precedence over Safe.
  ToxicityLevel overallLevelFor(Plant plant) {
    if (_selectedPets.any((p) => plant.levelFor(p) == ToxicityLevel.toxic)) {
      return ToxicityLevel.toxic;
    }
    if (_selectedPets.any((p) => plant.levelFor(p) == ToxicityLevel.unknown)) {
      return ToxicityLevel.unknown;
    }
    return ToxicityLevel.safe;
  }
}
