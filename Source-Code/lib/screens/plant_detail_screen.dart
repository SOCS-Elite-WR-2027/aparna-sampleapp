import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../data/plant_database.dart';
import '../models/pet_type.dart';
import '../models/plant.dart';
import '../models/toxicity_level.dart';
import '../state/app_state.dart';
import '../widgets/plant_card.dart';
import '../widgets/toxicity_badge.dart';
import 'emergency_screen.dart';

class PlantDetailScreen extends StatelessWidget {
  final Plant plant;

  const PlantDetailScreen({super.key, required this.plant});

  @override
  Widget build(BuildContext context) {
    final state = context.watch<AppState>();
    final isFav = state.isFavorite(plant.id);
    final overall = state.overallLevelFor(plant);
    final alternatives = overall == ToxicityLevel.safe
        ? const <Plant>[]
        : PlantDatabase.safeAlternativesFor(plant);

    return Scaffold(
      appBar: AppBar(
        title: Text(plant.commonName),
        actions: [
          IconButton(
            tooltip: isFav ? 'Remove favorite' : 'Add favorite',
            icon: Icon(
              isFav ? Icons.favorite : Icons.favorite_border,
              color: isFav ? Colors.red.shade600 : null,
            ),
            onPressed: () => state.toggleFavorite(plant.id),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: overall.backgroundColor,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: overall.color.withValues(alpha: 0.3)),
            ),
            child: Row(
              children: [
                CircleAvatar(
                  radius: 30,
                  backgroundColor: Colors.white,
                  child: Icon(Icons.eco, size: 32, color: overall.color),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        plant.commonName,
                        style: Theme.of(context).textTheme.titleLarge?.copyWith(
                              fontWeight: FontWeight.w800,
                            ),
                      ),
                      Text(
                        plant.scientificName,
                        style: const TextStyle(
                          fontStyle: FontStyle.italic,
                          fontSize: 14,
                        ),
                      ),
                      const SizedBox(height: 6),
                      ToxicityBadge(level: overall),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          if (plant.warning.isNotEmpty) ...[
            Card(
              color: overall == ToxicityLevel.toxic
                  ? const Color(0xFFFFEBEE)
                  : const Color(0xFFFFF8E1),
              child: Padding(
                padding: const EdgeInsets.all(14),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(
                      Icons.warning_amber_rounded,
                      color: overall == ToxicityLevel.toxic
                          ? Colors.red.shade800
                          : Colors.orange.shade800,
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        plant.warning,
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          color: overall == ToxicityLevel.toxic
                              ? Colors.red.shade900
                              : Colors.orange.shade900,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
          ],
          Text(
            'Overview',
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
          ),
          const SizedBox(height: 6),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(plant.description),
                  const SizedBox(height: 10),
                  Wrap(
                    spacing: 8,
                    runSpacing: 6,
                    children: [
                      Chip(label: Text('Family: ${plant.family}')),
                      Chip(label: Text(plant.category)),
                    ],
                  ),
                  if (plant.alternateNames.isNotEmpty) ...[
                    const SizedBox(height: 8),
                    Text(
                      'Also known as: ${plant.alternateNames.join(', ')}',
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: Colors.grey.shade700,
                          ),
                    ),
                  ],
                ],
              ),
            ),
          ),
          if (plant.toxicParts.isNotEmpty) ...[
            const SizedBox(height: 16),
            Text(
              'Dangerous Plant Parts',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
            ),
            const SizedBox(height: 6),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: plant.toxicParts
                  .map(
                    (part) => Chip(
                      avatar: const Icon(Icons.report_problem_outlined,
                          size: 16, color: Color(0xFFC62828)),
                      label: Text(part),
                    ),
                  )
                  .toList(),
            ),
          ],
          const SizedBox(height: 16),
          Text(
            'Toxicity by Pet',
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
          ),
          const SizedBox(height: 8),
          ...PetType.values.map((pet) {
            final info = plant.infoFor(pet);
            return Card(
              margin: const EdgeInsets.only(bottom: 10),
              child: Padding(
                padding: const EdgeInsets.all(14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(pet.icon, color: info.level.color),
                        const SizedBox(width: 8),
                        Text(
                          pet.label,
                          style: const TextStyle(
                            fontWeight: FontWeight.w700,
                            fontSize: 16,
                          ),
                        ),
                        const Spacer(),
                        ToxicityBadge(level: info.level, compact: true),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Text(info.notes),
                    if (info.symptoms.isNotEmpty) ...[
                      const SizedBox(height: 8),
                      Text(
                        'Possible symptoms:',
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                              fontWeight: FontWeight.w700,
                            ),
                      ),
                      const SizedBox(height: 4),
                      Wrap(
                        spacing: 6,
                        runSpacing: 6,
                        children: info.symptoms
                            .map((s) => Chip(
                                  visualDensity: VisualDensity.compact,
                                  label: Text(s, style: const TextStyle(fontSize: 12)),
                                ))
                            .toList(),
                      ),
                    ],
                  ],
                ),
              ),
            );
          }),
          if (overall != ToxicityLevel.safe) ...[
            const SizedBox(height: 8),
            FilledButton.icon(
              style: FilledButton.styleFrom(
                backgroundColor: const Color(0xFFC62828),
              ),
              onPressed: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const EmergencyScreen()),
              ),
              icon: const Icon(Icons.emergency),
              label: const Text('Suspected Ingestion? Open Emergency Guide'),
            ),
          ],
          if (alternatives.isNotEmpty) ...[
            const SizedBox(height: 20),
            Text(
              'Verified Pet-Safe Alternatives',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
            ),
            const SizedBox(height: 8),
            ...alternatives.map(
              (alt) => PlantCard(
                plant: alt,
                overallLevel: state.overallLevelFor(alt),
                isFavorite: state.isFavorite(alt.id),
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => PlantDetailScreen(plant: alt),
                  ),
                ),
                onFavoriteToggle: () => state.toggleFavorite(alt.id),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
