import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/toxicity_level.dart';
import '../state/app_state.dart';
import '../widgets/pet_selector_bar.dart';
import '../widgets/plant_card.dart';
import 'plant_detail_screen.dart';

enum _SearchFilter { all, safe, toxic, favorites }

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final TextEditingController _controller = TextEditingController();
  _SearchFilter _filter = _SearchFilter.all;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = context.watch<AppState>();
    final query = _controller.text;

    final filtered = state.allPlants.where((plant) {
      if (!plant.matchesQuery(query)) return false;
      final level = state.overallLevelFor(plant);
      switch (_filter) {
        case _SearchFilter.all:
          return true;
        case _SearchFilter.safe:
          return level == ToxicityLevel.safe;
        case _SearchFilter.toxic:
          return level == ToxicityLevel.toxic;
        case _SearchFilter.favorites:
          return state.isFavorite(plant.id);
      }
    }).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Search Plants',
          style: TextStyle(fontWeight: FontWeight.w800),
        ),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TextField(
                  controller: _controller,
                  onChanged: (_) => setState(() {}),
                  decoration: InputDecoration(
                    hintText: 'Search common or scientific name...',
                    prefixIcon: const Icon(Icons.search),
                    suffixIcon: query.isEmpty
                        ? null
                        : IconButton(
                            icon: const Icon(Icons.clear),
                            onPressed: () {
                              _controller.clear();
                              setState(() {});
                            },
                          ),
                  ),
                ),
                const SizedBox(height: 10),
                PetSelectorBar(
                  selectedPets: state.selectedPets,
                  onToggle: state.togglePet,
                ),
                const SizedBox(height: 8),
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: [
                      _FilterChip(
                        label: 'All',
                        selected: _filter == _SearchFilter.all,
                        onTap: () => setState(() => _filter = _SearchFilter.all),
                      ),
                      const SizedBox(width: 8),
                      _FilterChip(
                        label: 'Safe',
                        selected: _filter == _SearchFilter.safe,
                        onTap: () => setState(() => _filter = _SearchFilter.safe),
                      ),
                      const SizedBox(width: 8),
                      _FilterChip(
                        label: 'Toxic',
                        selected: _filter == _SearchFilter.toxic,
                        onTap: () => setState(() => _filter = _SearchFilter.toxic),
                      ),
                      const SizedBox(width: 8),
                      _FilterChip(
                        label: 'Favorites (${state.favoriteIds.length})',
                        selected: _filter == _SearchFilter.favorites,
                        onTap: () =>
                            setState(() => _filter = _SearchFilter.favorites),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: filtered.isEmpty
                ? Center(
                    child: Padding(
                      padding: const EdgeInsets.all(24),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(Icons.search_off,
                              size: 48, color: Colors.grey.shade400),
                          const SizedBox(height: 10),
                          Text(
                            'No matching plants found',
                            style: Theme.of(context).textTheme.titleMedium,
                          ),
                          const SizedBox(height: 6),
                          Text(
                            'Never assume an unlisted plant is safe for your pet.',
                            textAlign: TextAlign.center,
                            style: Theme.of(context)
                                .textTheme
                                .bodySmall
                                ?.copyWith(color: Colors.grey.shade600),
                          ),
                        ],
                      ),
                    ),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.fromLTRB(16, 4, 16, 16),
                    itemCount: filtered.length,
                    itemBuilder: (context, index) {
                      final plant = filtered[index];
                      return PlantCard(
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
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}

class _FilterChip extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback onTap;

  const _FilterChip({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ChoiceChip(
      label: Text(label),
      selected: selected,
      onSelected: (_) => onTap(),
    );
  }
}
