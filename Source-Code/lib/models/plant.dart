import 'pet_type.dart';
import 'toxicity_level.dart';

class PetToxicityInfo {
  final ToxicityLevel level;
  final String notes;
  final List<String> symptoms;

  const PetToxicityInfo({
    required this.level,
    required this.notes,
    this.symptoms = const [],
  });
}

class Plant {
  final String id;
  final String commonName;
  final String scientificName;
  final List<String> alternateNames;
  final String family;
  final String description;
  final String category;
  final List<String> toxicParts;
  final Map<PetType, PetToxicityInfo> toxicityByPet;
  final String warning;
  final List<String> safeAlternativeIds;
  final String imageUrl;

  const Plant({
    required this.id,
    required this.commonName,
    required this.scientificName,
    this.alternateNames = const [],
    required this.family,
    required this.description,
    required this.category,
    this.toxicParts = const [],
    required this.toxicityByPet,
    this.warning = '',
    this.safeAlternativeIds = const [],
    this.imageUrl = '',
  });

  /// Returns toxicity info for [petType]. Unknown pets always default to [ToxicityLevel.unknown].
  PetToxicityInfo infoFor(PetType petType) {
    return toxicityByPet[petType] ??
        const PetToxicityInfo(
          level: ToxicityLevel.unknown,
          notes: 'No verified toxicity data is available for this pet. Treat as unsafe.',
        );
  }

  ToxicityLevel levelFor(PetType petType) => infoFor(petType).level;

  bool isSafeForAllSelected(Iterable<PetType> pets) {
    if (pets.isEmpty) return false;
    return pets.every((p) => levelFor(p) == ToxicityLevel.safe);
  }

  bool isToxicForAny(Iterable<PetType> pets) {
    return pets.any((p) => levelFor(p) == ToxicityLevel.toxic);
  }

  bool matchesQuery(String query) {
    final q = query.trim().toLowerCase();
    if (q.isEmpty) return true;
    if (commonName.toLowerCase().contains(q)) return true;
    if (scientificName.toLowerCase().contains(q)) return true;
    if (family.toLowerCase().contains(q)) return true;
    if (category.toLowerCase().contains(q)) return true;
    return alternateNames.any((n) => n.toLowerCase().contains(q));
  }
}

class EducationArticle {
  final String id;
  final String title;
  final String subtitle;
  final String category;
  final List<String> paragraphs;
  final List<String> tips;

  const EducationArticle({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.category,
    required this.paragraphs,
    this.tips = const [],
  });
}
