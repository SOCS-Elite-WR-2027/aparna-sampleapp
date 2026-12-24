import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:plant_safe_pet/data/plant_database.dart';
import 'package:plant_safe_pet/main.dart';
import 'package:plant_safe_pet/models/pet_type.dart';
import 'package:plant_safe_pet/models/toxicity_level.dart';
import 'package:plant_safe_pet/services/plant_identification_service.dart';
import 'package:plant_safe_pet/services/toxicity_service.dart';
import 'package:plant_safe_pet/state/app_state.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  group('PlantDatabase', () {
    test('contains at least 30 verified plants', () {
      expect(PlantDatabase.plants.length, greaterThanOrEqualTo(30));
    });

    test('matches by common and scientific names', () {
      final byCommon = PlantDatabase.findByScientificOrCommonName('Monstera');
      final bySci =
          PlantDatabase.findByScientificOrCommonName('Lilium longiflorum');
      expect(byCommon?.id, 'monstera-deliciosa');
      expect(bySci?.id, 'easter-lily');
    });

    test('provides safe alternatives for toxic plants', () {
      final monstera = PlantDatabase.findById('monstera-deliciosa')!;
      final alts = PlantDatabase.safeAlternativesFor(monstera);
      expect(alts, isNotEmpty);
      for (final alt in alts) {
        expect(alt.levelFor(PetType.dog), ToxicityLevel.safe);
        expect(alt.levelFor(PetType.cat), ToxicityLevel.safe);
      }
    });
  });

  group('ToxicityService', () {
    const service = ToxicityService();

    test('unknown plants are NEVER classified as Safe', () {
      final res = service.checkByName('Completely Fictional Mystery Fern');
      expect(res.isKnown, isFalse);
      expect(res.levelFor(PetType.dog), ToxicityLevel.unknown);
      expect(res.levelFor(PetType.cat), ToxicityLevel.unknown);
      expect(res.levelFor(PetType.bird), ToxicityLevel.unknown);
    });

    test('Easter Lily is toxic to cats', () {
      final res = service.checkByName('Easter Lily');
      expect(res.isKnown, isTrue);
      expect(res.levelFor(PetType.cat), ToxicityLevel.toxic);
    });
  });

  group('PlantIdentificationService', () {
    test('rejects empty image bytes', () async {
      final service = PlantIdentificationService();
      final res = await service.identifyFromBytes(
        imageBytes: Uint8List(0),
        filename: 'empty.jpg',
        apiKey: 'dummy',
      );
      expect(res.success, isFalse);
      expect(res.errorMessage, isNotNull);
    });

    test('requests API key when none configured (never fakes results)', () async {
      final service = PlantIdentificationService();
      final res = await service.identifyFromBytes(
        imageBytes: Uint8List.fromList([1, 2, 3]),
        filename: 'leaf.jpg',
        apiKey: '',
      );
      expect(res.success, isFalse);
      expect(res.needsApiKey, isTrue);
      expect(res.candidates, isEmpty);
    });

    test('parses Pl@ntNet JSON response accurately', () {
      final service = PlantIdentificationService();
      const sampleJson = '''
      {
        "results": [
          {
            "score": 0.87,
            "species": {
              "scientificNameWithoutAuthor": "Monstera deliciosa",
              "commonNames": ["Swiss cheese plant"],
              "family": {"scientificNameWithoutAuthor": "Araceae"}
            }
          }
        ]
      }
      ''';
      final res = service.parseResponse(sampleJson);
      expect(res.success, isTrue);
      expect(res.isUncertain, isFalse);
      expect(res.candidates.length, 1);
      expect(res.candidates.first.matchedPlantId, 'monstera-deliciosa');
      expect(res.candidates.first.confidencePercent, '87.0%');
    });
  });

  group('PlantSafePet Widget Tests', () {
    testWidgets('renders Home screen and navigates tabs', (tester) async {
      final state = AppState();
      await state.load();

      await tester.pumpWidget(
        ChangeNotifierProvider.value(
          value: state,
          child: const PlantSafePetApp(),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('PlantSafePet'), findsOneWidget);
      expect(find.text('Scan'), findsWidgets);
      expect(find.text('Search'), findsWidgets);
      expect(find.text('Emergency'), findsWidgets);

      // Navigate to Search tab
      await tester.tap(find.byIcon(Icons.search_outlined));
      await tester.pumpAndSettle();
      expect(find.text('Search Plants'), findsOneWidget);

      // Navigate to Emergency tab
      await tester.tap(find.byIcon(Icons.emergency_outlined));
      await tester.pumpAndSettle();
      expect(find.text('Suspected Plant Ingestion'), findsOneWidget);
    });
  });
}
