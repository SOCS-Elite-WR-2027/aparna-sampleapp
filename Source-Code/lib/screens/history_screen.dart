import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../data/plant_database.dart';
import '../state/app_state.dart';
import '../widgets/toxicity_badge.dart';
import 'plant_detail_screen.dart';

class HistoryScreen extends StatelessWidget {
  const HistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final state = context.watch<AppState>();
    final history = state.scanHistory;

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Scan History',
          style: TextStyle(fontWeight: FontWeight.w800),
        ),
        actions: [
          if (history.isNotEmpty)
            IconButton(
              tooltip: 'Clear history',
              icon: const Icon(Icons.delete_outline),
              onPressed: () => state.clearScanHistory(),
            ),
        ],
      ),
      body: history.isEmpty
          ? Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.history, size: 52, color: Colors.grey.shade400),
                    const SizedBox(height: 10),
                    const Text('No scans yet'),
                    const SizedBox(height: 4),
                    Text(
                      'Identified plants will be saved here automatically.',
                      textAlign: TextAlign.center,
                      style: TextStyle(color: Colors.grey.shade600),
                    ),
                  ],
                ),
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: history.length,
              itemBuilder: (context, index) {
                final rec = history[index];
                final matched = rec.matchedPlantId != null
                    ? PlantDatabase.findById(rec.matchedPlantId!)
                    : null;
                final timeLabel =
                    '${rec.timestamp.year}-${rec.timestamp.month.toString().padLeft(2, '0')}-${rec.timestamp.day.toString().padLeft(2, '0')} '
                    '${rec.timestamp.hour.toString().padLeft(2, '0')}:${rec.timestamp.minute.toString().padLeft(2, '0')}';

                return Card(
                  margin: const EdgeInsets.only(bottom: 10),
                  child: ListTile(
                    title: Text(
                      rec.plantName,
                      style: const TextStyle(fontWeight: FontWeight.w700),
                    ),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        if (rec.scientificName.isNotEmpty)
                          Text(
                            rec.scientificName,
                            style: const TextStyle(fontStyle: FontStyle.italic),
                          ),
                        const SizedBox(height: 4),
                        Text(
                          '${(rec.confidence * 100).toStringAsFixed(1)}% • $timeLabel',
                          style: Theme.of(context).textTheme.bodySmall,
                        ),
                        const SizedBox(height: 6),
                        Wrap(
                          spacing: 6,
                          runSpacing: 4,
                          children: [
                            ToxicityBadge(level: rec.dogLevel, compact: true),
                            ToxicityBadge(level: rec.catLevel, compact: true),
                            ToxicityBadge(level: rec.birdLevel, compact: true),
                          ],
                        ),
                      ],
                    ),
                    trailing: matched != null
                        ? const Icon(Icons.chevron_right)
                        : null,
                    onTap: matched == null
                        ? null
                        : () => Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) =>
                                    PlantDetailScreen(plant: matched),
                              ),
                            ),
                  ),
                );
              },
            ),
    );
  }
}
