import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';
import '../data/emergency_data.dart';
import '../data/plant_database.dart';
import '../state/app_state.dart';
import '../widgets/plant_card.dart';
import 'plant_detail_screen.dart';

class EmergencyScreen extends StatelessWidget {
  const EmergencyScreen({super.key});

  Future<void> _dial(BuildContext context, String phone) async {
    final uri = Uri(scheme: 'tel', path: phone);
    try {
      final launched = await launchUrl(uri);
      if (!launched && context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Could not open dialer for $phone')),
        );
      }
    } catch (_) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Dial manually: $phone')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final state = context.watch<AppState>();
    final safeAlternatives = PlantDatabase.universallySafePlants.take(5).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Emergency & Safety',
          style: TextStyle(fontWeight: FontWeight.w800),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: const Color(0xFFC62828),
              borderRadius: BorderRadius.circular(18),
            ),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(Icons.emergency, color: Colors.white, size: 28),
                    SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        'Suspected Plant Ingestion',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 20,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 8),
                Text(
                  'Contact a licensed veterinarian or emergency animal hospital promptly. Never use unverified home remedies or induce vomiting unless instructed by a vet.',
                  style: TextStyle(color: Colors.white, fontSize: 14),
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),
          Text(
            'Immediate Action Steps',
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
          ),
          const SizedBox(height: 8),
          ...EmergencyData.steps.map(
            (step) => Card(
              margin: const EdgeInsets.only(bottom: 10),
              child: ListTile(
                leading: CircleAvatar(
                  backgroundColor: const Color(0xFFFFEBEE),
                  child: Text(
                    '${step.number}',
                    style: const TextStyle(
                      color: Color(0xFFC62828),
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
                title: Text(
                  step.title,
                  style: const TextStyle(fontWeight: FontWeight.w700),
                ),
                subtitle: Padding(
                  padding: const EdgeInsets.only(top: 4),
                  child: Text(step.description),
                ),
              ),
            ),
          ),
          const SizedBox(height: 16),
          Text(
            '24/7 Pet Poison Helplines',
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
          ),
          const SizedBox(height: 8),
          ...EmergencyData.contacts.map(
            (c) => Card(
              margin: const EdgeInsets.only(bottom: 10),
              child: ListTile(
                leading: const CircleAvatar(
                  backgroundColor: Color(0xFFE8F5E9),
                  child: Icon(Icons.phone, color: Color(0xFF2E7D32)),
                ),
                title: Text(
                  c.name,
                  style: const TextStyle(fontWeight: FontWeight.w700),
                ),
                subtitle: Text('${c.phone}\n${c.note}'),
                isThreeLine: true,
                trailing: IconButton(
                  tooltip: 'Call ${c.phone}',
                  icon: const Icon(Icons.call, color: Color(0xFF2E7D32)),
                  onPressed: () => _dial(context, c.phone),
                ),
              ),
            ),
          ),
          const SizedBox(height: 18),
          Text(
            'Verified Pet-Safe Plant Alternatives',
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
          ),
          const SizedBox(height: 8),
          ...safeAlternatives.map(
            (plant) => PlantCard(
              plant: plant,
              overallLevel: state.overallLevelFor(plant),
              isFavorite: state.isFavorite(plant.id),
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => PlantDetailScreen(plant: plant),
                ),
              ),
              onFavoriteToggle: () => state.toggleFavorite(plant.id),
            ),
          ),
        ],
      ),
    );
  }
}
