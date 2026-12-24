import '../data/plant_database.dart';
import '../models/pet_type.dart';
import '../models/plant.dart';
import '../models/toxicity_level.dart';

class ToxicityResult {
  final String plantName;
  final Plant? matchedPlant;
  final Map<PetType, PetToxicityInfo> detailsByPet;

  const ToxicityResult({
    required this.plantName,
    this.matchedPlant,
    required this.detailsByPet,
  });

  ToxicityLevel levelFor(PetType pet) {
    return detailsByPet[pet]?.level ?? ToxicityLevel.unknown;
  }

  bool get isKnown => matchedPlant != null;
}

class ToxicityService {
  const ToxicityService();

  /// Checks toxicity for a plant name or scientific name across Dogs, Cats, and Birds.
  /// Unrecognized plants strictly return [ToxicityLevel.unknown] — never Safe.
  ToxicityResult checkByName(String name) {
    final matched = PlantDatabase.findByScientificOrCommonName(name);
    if (matched != null) {
      return ToxicityResult(
        plantName: matched.commonName,
        matchedPlant: matched,
        detailsByPet: {
          for (final pet in PetType.values) pet: matched.infoFor(pet),
        },
      );
    }

    const unknownInfo = PetToxicityInfo(
      level: ToxicityLevel.unknown,
      notes:
          'This plant is not yet in the verified PlantSafePet database. Never assume an unknown plant is safe — keep it away from pets and consult a veterinarian.',
    );

    return ToxicityResult(
      plantName: name.trim().isEmpty ? 'Unknown Plant' : name.trim(),
      matchedPlant: null,
      detailsByPet: {
        PetType.dog: unknownInfo,
        PetType.cat: unknownInfo,
        PetType.bird: unknownInfo,
      },
    );
  }
}
