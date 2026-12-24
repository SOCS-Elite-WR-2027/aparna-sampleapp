import '../models/plant.dart';

class EducationData {
  static const List<EducationArticle> articles = [
    EducationArticle(
      id: 'lily-danger',
      title: 'Why True Lilies Are an Emergency for Cats',
      subtitle: 'Even pollen or vase water can cause acute kidney failure.',
      category: 'Critical Safety',
      paragraphs: [
        'True lilies (Lilium and Hemerocallis species, such as Easter lilies, Asiatic lilies, and daylilies) are among the most dangerous household plants for cats.',
        'Every part of the plant is toxic to felines, including petals, leaves, stems, pollen, and even the water sitting in the vase. Grooming a tiny dusting of pollen off their fur is enough to trigger rapid kidney injury.',
        'If you share your home with a cat, replace lilies with verified safe blooms like Moth Orchids, African Violets, or Roses (without thorns).',
      ],
      tips: [
        'Check flower bouquets carefully before bringing them indoors.',
        'Never leave lilies on high shelves — cats can jump and shed pollen easily.',
        'If exposure is suspected, seek emergency veterinary care immediately.',
      ],
    ),
    EducationArticle(
      id: 'calcium-oxalates',
      title: 'Understanding Calcium Oxalate Plants',
      subtitle: 'Monstera, Pothos, Peace Lily, and Dieffenbachia.',
      category: 'Plant Science',
      paragraphs: [
        'Many popular foliage plants belong to the Araceae family and contain microscopic needle-like crystals called insoluble calcium oxalates.',
        'When a dog, cat, or bird chews the leaf or stem, these crystals immediately penetrate oral tissues, causing intense burning, drooling, swelling, and vomiting.',
        'While rarely fatal on their own, severe swelling can interfere with swallowing or breathing and always warrants prompt veterinary advice.',
      ],
      tips: [
        'Swap trailing pothos for pet-safe Spider Plants or Peperomia.',
        'Keep toxic plants completely out of reach rather than relying on repellents.',
      ],
    ),
    EducationArticle(
      id: 'bird-safe-homes',
      title: 'Plant Safety Basics for Pet Birds',
      subtitle: 'Birds explore with their beaks and have sensitive airways.',
      category: 'Avian Care',
      paragraphs: [
        'Companion birds chew curiously on leaves, stems, soil, and bark. Because birds have small body weights and sensitive respiratory systems, toxic plants and volatile plant oils affect them much faster than larger pets.',
        'In addition to avoiding toxic plants, watch out for fertilizers, pesticides, and moldy potting soil, which can all pose serious risks.',
      ],
      tips: [
        'Always verify both the plant species and any soil additives.',
        'Provide safe enrichment like fresh pet-safe herbs (basil, rosemary) in moderation.',
        'If a plant\'s avian toxicity is unknown, treat it as unsafe.',
      ],
    ),
    EducationArticle(
      id: 'safe-home-checklist',
      title: 'Creating a Pet-Friendly Indoor Jungle',
      subtitle: 'Simple habits to prevent accidental plant ingestion.',
      category: 'Prevention',
      paragraphs: [
        'You do not have to give up greenery to keep pets safe. Start by labeling every plant with its scientific name so you can verify toxicity accurately.',
        'Remember that even non-toxic plants can cause mild stomach upset if eaten in large quantities, and decorative pebbles or fertilizers may pose choking or chemical hazards.',
      ],
      tips: [
        'Choose verified safe plants like Spider Plant, Boston Fern, Parlor Palm, and Calathea.',
        'Keep your veterinarian\'s emergency phone number saved in your phone.',
        'Never assume an unknown plant is safe.',
      ],
    ),
  ];
}
