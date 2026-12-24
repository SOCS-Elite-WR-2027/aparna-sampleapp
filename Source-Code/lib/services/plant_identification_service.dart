import 'dart:convert';
import 'dart:typed_data';
import 'package:http/http.dart' as http;
import 'package:http_parser/http_parser.dart';
import '../data/plant_database.dart';
import '../models/scan_record.dart';

/// Real Pl@ntNet API client.
/// Never fabricates or mocks identification results.
/// Configure your key via `--dart-define=PLANTNET_API_KEY=YOUR_KEY`
/// or inside the app Settings screen.
class PlantIdentificationService {
  static const String envApiKey = String.fromEnvironment('PLANTNET_API_KEY');
  static const double uncertaintyThreshold = 0.35;
  static const String _baseUrl = 'https://my-api.plantnet.org/v2/identify/all';

  final http.Client _client;

  PlantIdentificationService({http.Client? client})
      : _client = client ?? http.Client();

  String resolveApiKey(String savedKey) {
    if (savedKey.trim().isNotEmpty) return savedKey.trim();
    return envApiKey.trim();
  }

  Future<IdentificationResult> identifyFromBytes({
    required Uint8List imageBytes,
    required String filename,
    required String apiKey,
  }) async {
    if (imageBytes.isEmpty) {
      return const IdentificationResult(
        success: false,
        errorMessage: 'The selected image is empty or invalid. Please try another photo.',
      );
    }

    final resolvedKey = resolveApiKey(apiKey);
    if (resolvedKey.isEmpty) {
      return const IdentificationResult(
        success: false,
        needsApiKey: true,
        errorMessage:
            'No Pl@ntNet API key is configured. Add your free key in Settings or pass --dart-define=PLANTNET_API_KEY=YOUR_KEY when running the app.',
      );
    }

    final uri = Uri.parse('$_baseUrl?api-key=$resolvedKey');
    final request = http.MultipartRequest('POST', uri)
      ..fields['organs'] = 'auto'
      ..files.add(
        http.MultipartFile.fromBytes(
          'images',
          imageBytes,
          filename: filename.isEmpty ? 'plant.jpg' : filename,
          contentType: _detectContentType(filename),
        ),
      );

    try {
      final streamed = await _client.send(request).timeout(const Duration(seconds: 25));
      final response = await http.Response.fromStream(streamed);

      if (response.statusCode == 401 || response.statusCode == 403) {
        return const IdentificationResult(
          success: false,
          needsApiKey: true,
          errorMessage: 'Invalid or unauthorized Pl@ntNet API key. Please verify your key in Settings.',
        );
      }

      if (response.statusCode == 404) {
        return const IdentificationResult(
          success: false,
          isUncertain: true,
          errorMessage: 'Could not identify a plant in this image. Try a clearer close-up of the leaves or flowers.',
        );
      }

      if (response.statusCode < 200 || response.statusCode >= 300) {
        return IdentificationResult(
          success: false,
          errorMessage: 'Plant identification service returned HTTP ${response.statusCode}. Please try again later.',
        );
      }

      return parseResponse(response.body);
    } catch (e) {
      return IdentificationResult(
        success: false,
        errorMessage: 'Network or server error while identifying the plant: $e',
      );
    }
  }

  /// Parses a real Pl@ntNet JSON payload into [IdentificationResult].
  IdentificationResult parseResponse(String body) {
    try {
      final data = jsonDecode(body) as Map<String, dynamic>;
      final results = (data['results'] as List<dynamic>? ?? const []);
      if (results.isEmpty) {
        return const IdentificationResult(
          success: false,
          isUncertain: true,
          errorMessage: 'No plant matches were returned. Please try another photo.',
        );
      }

      final candidates = <IdentificationCandidate>[];
      for (final raw in results.take(5)) {
        final item = raw as Map<String, dynamic>;
        final score = (item['score'] as num?)?.toDouble() ?? 0.0;
        final species = item['species'] as Map<String, dynamic>? ?? const {};
        final sciName =
            species['scientificNameWithoutAuthor'] as String? ??
            species['scientificName'] as String? ??
            'Unknown species';
        final commonList = (species['commonNames'] as List<dynamic>? ?? const []);
        final commonName = commonList.isNotEmpty ? commonList.first.toString() : sciName;
        final familyMap = species['family'] as Map<String, dynamic>? ?? const {};
        final family = familyMap['scientificNameWithoutAuthor'] as String? ?? '';

        final matched = PlantDatabase.findByScientificOrCommonName(sciName) ??
            PlantDatabase.findByScientificOrCommonName(commonName);

        candidates.add(
          IdentificationCandidate(
            scientificName: sciName,
            commonName: commonName,
            confidence: score,
            family: family,
            matchedPlantId: matched?.id,
          ),
        );
      }

      final topConfidence = candidates.first.confidence;
      return IdentificationResult(
        success: true,
        candidates: candidates,
        isUncertain: topConfidence < uncertaintyThreshold,
      );
    } catch (e) {
      return IdentificationResult(
        success: false,
        errorMessage: 'Failed to parse plant identification response: $e',
      );
    }
  }

  MediaType _detectContentType(String filename) {
    final lower = filename.toLowerCase();
    if (lower.endsWith('.png')) return MediaType('image', 'png');
    if (lower.endsWith('.webp')) return MediaType('image', 'webp');
    return MediaType('image', 'jpeg');
  }
}
