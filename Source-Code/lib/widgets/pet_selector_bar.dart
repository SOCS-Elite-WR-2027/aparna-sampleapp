import 'package:flutter/material.dart';
import '../models/pet_type.dart';

class PetSelectorBar extends StatelessWidget {
  final Set<PetType> selectedPets;
  final ValueChanged<PetType> onToggle;

  const PetSelectorBar({
    super.key,
    required this.selectedPets,
    required this.onToggle,
  });

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: PetType.values.map((pet) {
        final isSelected = selectedPets.contains(pet);
        return FilterChip(
          selected: isSelected,
          avatar: Icon(
            pet.icon,
            size: 18,
            color: isSelected
                ? Theme.of(context).colorScheme.primary
                : Colors.grey.shade600,
          ),
          label: Text(pet.label),
          onSelected: (_) => onToggle(pet),
        );
      }).toList(),
    );
  }
}
