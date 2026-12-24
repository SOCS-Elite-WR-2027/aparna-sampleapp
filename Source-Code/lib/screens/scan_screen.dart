import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';
import '../data/plant_database.dart';
import '../models/scan_record.dart';
import '../models/toxicity_level.dart';
import '../services/plant_identification_service.dart';
import '../state/app_state.dart';
import '../widgets/toxicity_badge.dart';
import 'plant_detail_screen.dart';
import 'settings_screen.dart';

class ScanScreen extends StatefulWidget {
  const ScanScreen({super.key});

  @override
  State<ScanScreen> createState() => _ScanScreenState();
}

class _ScanScreenState extends State<ScanScreen> {
  final ImagePicker _picker = ImagePicker();
  final PlantIdentificationService _idService = PlantIdentificationService();

  Uint8List? _imageBytes;
  String _imageName = '';
  bool _loading = false;
  IdentificationResult? _result;

  Future<void> _pickAndIdentify(ImageSource source) async {
    try {
      final file = await _picker.pickImage(
        source: source,
        maxWidth: 1600,
        imageQuality: 85,
      );
      if (file == null) return;

      final bytes = await file.readAsBytes();
      if (!mounted) return;
      setState(() {
        _imageBytes = bytes;
        _imageName = file.name;
        _loading = true;
        _result = null;
      });

      final state = context.read<AppState>();
      final res = await _idService.identifyFromBytes(
        imageBytes: bytes,
        filename: file.name,
        apiKey: state.apiKey,
      );

      if (res.success && res.candidates.isNotEmpty) {
        await state.addScanRecord(res.candidates.first);
      }

      if (!mounted) return;
      setState(() {
        _result = res;
        _loading = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _loading = false;
        _result = IdentificationResult(
          success: false,
          errorMessage: 'Unable to open image or camera: $e',
        );
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final state = context.watch<AppState>();
    final hasKey = _idService.resolveApiKey(state.apiKey).isNotEmpty;

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Scan & Identify',
          style: TextStyle(fontWeight: FontWeight.w800),
        ),
        actions: [
          IconButton(
            tooltip: 'Configure API Key',
            icon: const Icon(Icons.key),
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const SettingsScreen()),
            ),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          if (!hasKey)
            Card(
              color: const Color(0xFFFFF8E1),
              child: Padding(
                padding: const EdgeInsets.all(14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(Icons.key_off, color: Colors.orange.shade900),
                        const SizedBox(width: 8),
                        Text(
                          'Pl@ntNet API Key Required',
                          style: TextStyle(
                            fontWeight: FontWeight.w700,
                            color: Colors.orange.shade900,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Text(
                      'PlantSafePet uses the real Pl@ntNet API and never generates fake plant results. Add your free API key in Settings or pass --dart-define=PLANTNET_API_KEY=YOUR_KEY.',
                      style: TextStyle(color: Colors.orange.shade900),
                    ),
                    const SizedBox(height: 8),
                    OutlinedButton(
                      onPressed: () => Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => const SettingsScreen()),
                      ),
                      child: const Text('Open Settings'),
                    ),
                  ],
                ),
              ),
            ),
          const SizedBox(height: 12),
          Container(
            height: 220,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: Colors.green.shade100),
            ),
            child: _imageBytes == null
                ? Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.local_florist_outlined,
                          size: 56, color: Colors.green.shade300),
                      const SizedBox(height: 10),
                      const Text(
                        'Capture or upload a clear photo of leaves or flowers',
                        textAlign: TextAlign.center,
                      ),
                    ],
                  )
                : ClipRRect(
                    borderRadius: BorderRadius.circular(18),
                    child: Image.memory(
                      _imageBytes!,
                      fit: BoxFit.cover,
                      width: double.infinity,
                    ),
                  ),
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              Expanded(
                child: FilledButton.icon(
                  onPressed: _loading
                      ? null
                      : () => _pickAndIdentify(
                            kIsWeb ? ImageSource.gallery : ImageSource.camera,
                          ),
                  icon: Icon(kIsWeb ? Icons.photo_camera : Icons.camera_alt),
                  label: Text(kIsWeb ? 'Camera / Photo' : 'Take Photo'),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: _loading
                      ? null
                      : () => _pickAndIdentify(ImageSource.gallery),
                  icon: const Icon(Icons.upload_file),
                  label: const Text('Upload Image'),
                ),
              ),
            ],
          ),
          if (_imageName.isNotEmpty) ...[
            const SizedBox(height: 8),
            Text(
              'Selected: $_imageName',
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ],
          const SizedBox(height: 16),
          if (_loading)
            const Card(
              child: Padding(
                padding: EdgeInsets.all(24),
                child: Column(
                  children: [
                    CircularProgressIndicator(),
                    SizedBox(height: 12),
                    Text('Identifying plant with Pl@ntNet API...'),
                  ],
                ),
              ),
            ),
          if (!_loading && _result != null) _buildResultCard(context, state, _result!),
        ],
      ),
    );
  }

  Widget _buildResultCard(
    BuildContext context,
    AppState state,
    IdentificationResult result,
  ) {
    if (!result.success) {
      return Card(
        color: const Color(0xFFFFEBEE),
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(Icons.error_outline, color: Colors.red.shade800),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  result.errorMessage ?? 'Identification failed.',
                  style: TextStyle(color: Colors.red.shade900),
                ),
              ),
            ],
          ),
        ),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (result.isUncertain)
          Card(
            color: const Color(0xFFFFF3E0),
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Text(
                'Low confidence match. Never assume an uncertain plant is safe — verify manually or consult a veterinarian.',
                style: TextStyle(
                  color: Colors.orange.shade900,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
        const SizedBox(height: 8),
        Text(
          'Identification Results',
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w700,
              ),
        ),
        const SizedBox(height: 8),
        ...result.candidates.map((c) {
          final matchedPlant = c.matchedPlantId != null
              ? PlantDatabase.findById(c.matchedPlantId!)
              : null;
          final level = matchedPlant != null
              ? state.overallLevelFor(matchedPlant)
              : ToxicityLevel.unknown;

          return Card(
            margin: const EdgeInsets.only(bottom: 10),
            child: ListTile(
              title: Text(
                c.commonName,
                style: const TextStyle(fontWeight: FontWeight.w700),
              ),
              subtitle: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    c.scientificName,
                    style: const TextStyle(fontStyle: FontStyle.italic),
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      Text('Confidence: ${c.confidencePercent}'),
                      const SizedBox(width: 10),
                      ToxicityBadge(level: level, compact: true),
                    ],
                  ),
                ],
              ),
              trailing: matchedPlant != null
                  ? const Icon(Icons.chevron_right)
                  : null,
              onTap: matchedPlant == null
                  ? null
                  : () => Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) =>
                              PlantDetailScreen(plant: matchedPlant),
                        ),
                      ),
            ),
          );
        }),
      ],
    );
  }
}
