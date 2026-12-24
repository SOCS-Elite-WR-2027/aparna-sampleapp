import 'toxicity_level.dart';

class IdentificationCandidate {
  final String scientificName;
  final String commonName;
  final double confidence; // 0.0 - 1.0
  final String family;
  final String? matchedPlantId;

  const IdentificationCandidate({
    required this.scientificName,
    required this.commonName,
    required this.confidence,
    this.family = '',
    this.matchedPlantId,
  });

  String get confidencePercent => '${(confidence * 100).toStringAsFixed(1)}%';
}

class IdentificationResult {
  final bool success;
  final List<IdentificationCandidate> candidates;
  final String? errorMessage;
  final bool isUncertain;
  final bool needsApiKey;

  const IdentificationResult({
    required this.success,
    this.candidates = const [],
    this.errorMessage,
    this.isUncertain = false,
    this.needsApiKey = false,
  });
}

class ScanRecord {
  final String id;
  final String plantName;
  final String scientificName;
  final double confidence;
  final DateTime timestamp;
  final String? matchedPlantId;
  final ToxicityLevel dogLevel;
  final ToxicityLevel catLevel;
  final ToxicityLevel birdLevel;

  const ScanRecord({
    required this.id,
    required this.plantName,
    required this.scientificName,
    required this.confidence,
    required this.timestamp,
    this.matchedPlantId,
    required this.dogLevel,
    required this.catLevel,
    required this.birdLevel,
  });

  Map<String, dynamic> toJson() => {
        'id': id,
        'plantName': plantName,
        'scientificName': scientificName,
        'confidence': confidence,
        'timestamp': timestamp.toIso8601String(),
        'matchedPlantId': matchedPlantId,
        'dogLevel': dogLevel.name,
        'catLevel': catLevel.name,
        'birdLevel': birdLevel.name,
      };

  factory ScanRecord.fromJson(Map<String, dynamic> json) {
    ToxicityLevel parseLevel(String? raw) {
      switch (raw) {
        case 'safe':
          return ToxicityLevel.safe;
        case 'toxic':
          return ToxicityLevel.toxic;
        case 'unknown':
        default:
          return ToxicityLevel.unknown;
      }
    }

    return ScanRecord(
      id: json['id'] as String? ?? '',
      plantName: json['plantName'] as String? ?? 'Unknown Plant',
      scientificName: json['scientificName'] as String? ?? '',
      confidence: (json['confidence'] as num?)?.toDouble() ?? 0.0,
      timestamp: DateTime.tryParse(json['timestamp'] as String? ?? '') ?? DateTime.now(),
      matchedPlantId: json['matchedPlantId'] as String?,
      dogLevel: parseLevel(json['dogLevel'] as String?),
      catLevel: parseLevel(json['catLevel'] as String?),
      birdLevel: parseLevel(json['birdLevel'] as String?),
    );
  }
}
