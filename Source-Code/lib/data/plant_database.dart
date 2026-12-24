import '../models/pet_type.dart';
import '../models/plant.dart';
import '../models/toxicity_level.dart';

/// Verified common household and garden plant database (36 plants).
/// Toxicity classifications reflect general ASPCA and avian safety references.
/// Note: Always consult a licensed veterinarian for suspected ingestion.
class PlantDatabase {
  static const List<Plant> plants = [
    // --- TOXIC / DANGEROUS PLANTS ---
    Plant(
      id: 'monstera-deliciosa',
      commonName: 'Monstera',
      scientificName: 'Monstera deliciosa',
      alternateNames: ['Swiss Cheese Plant', 'Split-Leaf Philodendron'],
      family: 'Araceae',
      category: 'Houseplant',
      description: 'Popular tropical indoor plant known for large, perforated leaves.',
      toxicParts: ['Leaves', 'Stems', 'Sap'],
      warning: 'Contains insoluble calcium oxalate crystals that cause immediate oral irritation.',
      safeAlternativeIds: ['calathea-orbifolia', 'parlor-palm', 'boston-fern'],
      toxicityByPet: {
        PetType.dog: PetToxicityInfo(
          level: ToxicityLevel.toxic,
          notes: 'Oral irritation, intense burning of mouth and lips, drooling, and vomiting.',
          symptoms: ['Oral irritation', 'Drooling', 'Vomiting', 'Difficulty swallowing'],
        ),
        PetType.cat: PetToxicityInfo(
          level: ToxicityLevel.toxic,
          notes: 'Causes painful oral irritation, pawing at mouth, drooling, and vomiting.',
          symptoms: ['Oral irritation', 'Drooling', 'Vomiting', 'Pawing at mouth'],
        ),
        PetType.bird: PetToxicityInfo(
          level: ToxicityLevel.toxic,
          notes: 'Calcium oxalate crystals can severely irritate a bird\'s beak, tongue, and crop.',
          symptoms: ['Oral swelling', 'Loss of appetite', 'Regurgitation', 'Distress'],
        ),
      },
    ),
    Plant(
      id: 'easter-lily',
      commonName: 'Easter Lily',
      scientificName: 'Lilium longiflorum',
      alternateNames: ['Trumpet Lily', 'True Lily'],
      family: 'Liliaceae',
      category: 'Flowering Plant',
      description: 'Fragrant white flowering plant often kept indoors during spring.',
      toxicParts: ['Petals', 'Leaves', 'Stems', 'Pollen', 'Vase Water'],
      warning: 'EXTREMELY TOXIC to cats — even tiny amounts of pollen or vase water can cause fatal kidney failure.',
      safeAlternativeIds: ['african-violet', 'moth-orchid', 'christmas-cactus'],
      toxicityByPet: {
        PetType.dog: PetToxicityInfo(
          level: ToxicityLevel.toxic,
          notes: 'Can cause gastrointestinal upset if ingested.',
          symptoms: ['Vomiting', 'Diarrhea', 'Drooling'],
        ),
        PetType.cat: PetToxicityInfo(
          level: ToxicityLevel.toxic,
          notes: 'Life-threatening emergency. Causes acute kidney failure even from grooming pollen off fur.',
          symptoms: ['Vomiting', 'Lethargy', 'Loss of appetite', 'Kidney failure'],
        ),
        PetType.bird: PetToxicityInfo(
          level: ToxicityLevel.unknown,
          notes: 'Avian toxicity data is limited. Treat as unsafe and keep strictly away from birds.',
          symptoms: ['Possible GI upset'],
        ),
      },
    ),
    Plant(
      id: 'pothos',
      commonName: 'Pothos',
      scientificName: 'Epipremnum aureum',
      alternateNames: ['Devil\'s Ivy', 'Golden Pothos', 'Money Plant'],
      family: 'Araceae',
      category: 'Houseplant',
      description: 'Hardy trailing vine widely used in hanging baskets and shelves.',
      toxicParts: ['Leaves', 'Stems'],
      warning: 'Contains insoluble calcium oxalate crystals.',
      safeAlternativeIds: ['spider-plant', 'peperomia-obtusifolia', 'boston-fern'],
      toxicityByPet: {
        PetType.dog: PetToxicityInfo(
          level: ToxicityLevel.toxic,
          notes: 'Causes oral burning, drooling, vomiting, and difficulty swallowing.',
          symptoms: ['Oral irritation', 'Drooling', 'Vomiting', 'Swelling'],
        ),
        PetType.cat: PetToxicityInfo(
          level: ToxicityLevel.toxic,
          notes: 'Irritates mouth and gastrointestinal tract upon chewing.',
          symptoms: ['Oral irritation', 'Excessive salivation', 'Vomiting'],
        ),
        PetType.bird: PetToxicityInfo(
          level: ToxicityLevel.toxic,
          notes: 'Can cause oral and digestive tract irritation.',
          symptoms: ['Beak irritation', 'Regurgitation', 'Lethargy'],
        ),
      },
    ),
    Plant(
      id: 'sago-palm',
      commonName: 'Sago Palm',
      scientificName: 'Cycas revoluta',
      alternateNames: ['King Sago', 'Cycad'],
      family: 'Cycadaceae',
      category: 'Palm / Outdoor',
      description: 'Ornamental cycad commonly sold as a small indoor palm or landscape plant.',
      toxicParts: ['All parts', 'Seeds (most toxic)', 'Leaves', 'Roots'],
      warning: 'HIGHLY FATAL — contains cycasin which causes severe liver failure. Seek emergency vet care immediately.',
      safeAlternativeIds: ['parlor-palm', 'areca-palm', 'majesty-palm'],
      toxicityByPet: {
        PetType.dog: PetToxicityInfo(
          level: ToxicityLevel.toxic,
          notes: 'Severe poisoning; even one seed can be fatal without immediate emergency treatment.',
          symptoms: ['Vomiting', 'Jaundice', 'Seizures', 'Liver failure'],
        ),
        PetType.cat: PetToxicityInfo(
          level: ToxicityLevel.toxic,
          notes: 'Extremely toxic to cats; causes rapid liver damage and neurological signs.',
          symptoms: ['Vomiting', 'Lethargy', 'Bleeding', 'Liver failure'],
        ),
        PetType.bird: PetToxicityInfo(
          level: ToxicityLevel.toxic,
          notes: 'Severely toxic; ingestion is a veterinary emergency.',
          symptoms: ['Weakness', 'Regurgitation', 'Seizures'],
        ),
      },
    ),
    Plant(
      id: 'snake-plant',
      commonName: 'Snake Plant',
      scientificName: 'Dracaena trifasciata',
      alternateNames: ['Mother-in-Law\'s Tongue', 'Sansevieria'],
      family: 'Asparagaceae',
      category: 'Houseplant',
      description: 'Low-maintenance upright succulent with sword-like variegated leaves.',
      toxicParts: ['Leaves'],
      warning: 'Contains saponins that cause mild to moderate gastrointestinal upset.',
      safeAlternativeIds: ['spider-plant', 'calathea-orbifolia', 'haworthia-zebra'],
      toxicityByPet: {
        PetType.dog: PetToxicityInfo(
          level: ToxicityLevel.toxic,
          notes: 'Saponins cause nausea, vomiting, and diarrhea.',
          symptoms: ['Nausea', 'Vomiting', 'Diarrhea'],
        ),
        PetType.cat: PetToxicityInfo(
          level: ToxicityLevel.toxic,
          notes: 'Causes GI upset and excessive salivation if chewed.',
          symptoms: ['Nausea', 'Vomiting', 'Diarrhea', 'Drooling'],
        ),
        PetType.bird: PetToxicityInfo(
          level: ToxicityLevel.unknown,
          notes: 'Limited avian toxicity studies; treat as unsafe.',
          symptoms: ['Possible GI upset'],
        ),
      },
    ),
    Plant(
      id: 'peace-lily',
      commonName: 'Peace Lily',
      scientificName: 'Spathiphyllum wallisii',
      alternateNames: ['Mauna Loa', 'White Sails'],
      family: 'Araceae',
      category: 'Houseplant',
      description: 'Shade-tolerant indoor plant producing white spathes.',
      toxicParts: ['Leaves', 'Stems', 'Flowers'],
      warning: 'Contains calcium oxalate crystals that irritate oral tissues.',
      safeAlternativeIds: ['moth-orchid', 'african-violet', 'calathea-orbifolia'],
      toxicityByPet: {
        PetType.dog: PetToxicityInfo(
          level: ToxicityLevel.toxic,
          notes: 'Oral irritation, intense burning, drooling, and vomiting.',
          symptoms: ['Oral irritation', 'Drooling', 'Vomiting'],
        ),
        PetType.cat: PetToxicityInfo(
          level: ToxicityLevel.toxic,
          notes: 'Irritates mouth and throat; can cause vomiting and difficulty swallowing.',
          symptoms: ['Oral irritation', 'Drooling', 'Vomiting', 'Difficulty swallowing'],
        ),
        PetType.bird: PetToxicityInfo(
          level: ToxicityLevel.toxic,
          notes: 'Irritating to avian oral cavity and crop.',
          symptoms: ['Oral irritation', 'Loss of appetite', 'Regurgitation'],
        ),
      },
    ),
    Plant(
      id: 'aloe-vera',
      commonName: 'Aloe Vera',
      scientificName: 'Aloe barbadensis miller',
      alternateNames: ['Medicinal Aloe', 'True Aloe'],
      family: 'Asphodelaceae',
      category: 'Succulent',
      description: 'Fleshy succulent widely kept on sunny windowsills for its soothing gel.',
      toxicParts: ['Latex (yellow sap under skin)', 'Outer leaf'],
      warning: 'While the clear inner gel is milder, the latex layer is toxic to pets.',
      safeAlternativeIds: ['haworthia-zebra', 'burros-tail', 'echeveria'],
      toxicityByPet: {
        PetType.dog: PetToxicityInfo(
          level: ToxicityLevel.toxic,
          notes: 'Saponins and anthraquinones can cause vomiting, diarrhea, and lethargy.',
          symptoms: ['Vomiting', 'Lethargy', 'Diarrhea'],
        ),
        PetType.cat: PetToxicityInfo(
          level: ToxicityLevel.toxic,
          notes: 'Toxic latex can cause vomiting, diarrhea, and tremors.',
          symptoms: ['Vomiting', 'Diarrhea', 'Lethargy', 'Tremors'],
        ),
        PetType.bird: PetToxicityInfo(
          level: ToxicityLevel.toxic,
          notes: 'Latex layer can cause digestive upset in birds.',
          symptoms: ['Diarrhea', 'Lethargy', 'Appetite loss'],
        ),
      },
    ),
    Plant(
      id: 'zz-plant',
      commonName: 'ZZ Plant',
      scientificName: 'Zamioculcas zamiifolia',
      alternateNames: ['Zanzibar Gem'],
      family: 'Araceae',
      category: 'Houseplant',
      description: 'Glossy, drought-tolerant indoor plant popular in offices and apartments.',
      toxicParts: ['Leaves', 'Stems', 'Rhizomes'],
      warning: 'Contains calcium oxalate crystals throughout the plant.',
      safeAlternativeIds: ['peperomia-obtusifolia', 'cast-iron-plant', 'parlor-palm'],
      toxicityByPet: {
        PetType.dog: PetToxicityInfo(
          level: ToxicityLevel.toxic,
          notes: 'May cause stomach upset, vomiting, and oral irritation.',
          symptoms: ['Oral irritation', 'Vomiting', 'Diarrhea'],
        ),
        PetType.cat: PetToxicityInfo(
          level: ToxicityLevel.toxic,
          notes: 'Causes irritation of the mouth and gastrointestinal tract.',
          symptoms: ['Oral irritation', 'Drooling', 'Vomiting'],
        ),
        PetType.bird: PetToxicityInfo(
          level: ToxicityLevel.toxic,
          notes: 'Can irritate beak and digestive tract.',
          symptoms: ['Beak irritation', 'Regurgitation'],
        ),
      },
    ),
    Plant(
      id: 'dieffenbachia',
      commonName: 'Dieffenbachia',
      scientificName: 'Dieffenbachia seguine',
      alternateNames: ['Dumb Cane', 'Leopard Lily'],
      family: 'Araceae',
      category: 'Houseplant',
      description: 'Broad-leafed tropical plant with cream and green patterned foliage.',
      toxicParts: ['All parts', 'Sap'],
      warning: 'Causes severe swelling of mouth and tongue which may interfere with breathing.',
      safeAlternativeIds: ['calathea-orbifolia', 'prayer-plant', 'cast-iron-plant'],
      toxicityByPet: {
        PetType.dog: PetToxicityInfo(
          level: ToxicityLevel.toxic,
          notes: 'Intense oral burning, swelling, drooling, and vomiting.',
          symptoms: ['Oral swelling', 'Drooling', 'Vomiting', 'Difficulty swallowing'],
        ),
        PetType.cat: PetToxicityInfo(
          level: ToxicityLevel.toxic,
          notes: 'Severe oral and esophageal irritation with swelling.',
          symptoms: ['Oral swelling', 'Drooling', 'Vomiting', 'Difficulty swallowing'],
        ),
        PetType.bird: PetToxicityInfo(
          level: ToxicityLevel.toxic,
          notes: 'Highly irritating to mucous membranes; avoid completely.',
          symptoms: ['Oral swelling', 'Distress', 'Loss of appetite'],
        ),
      },
    ),
    Plant(
      id: 'philodendron',
      commonName: 'Heartleaf Philodendron',
      scientificName: 'Philodendron hederaceum',
      alternateNames: ['Sweetheart Plant'],
      family: 'Araceae',
      category: 'Houseplant',
      description: 'Fast-growing indoor vine with velvety heart-shaped leaves.',
      toxicParts: ['Leaves', 'Stems'],
      warning: 'Contains insoluble calcium oxalate crystals.',
      safeAlternativeIds: ['peperomia-obtusifolia', 'spider-plant', 'prayer-plant'],
      toxicityByPet: {
        PetType.dog: PetToxicityInfo(
          level: ToxicityLevel.toxic,
          notes: 'Oral irritation, drooling, and vomiting.',
          symptoms: ['Oral irritation', 'Drooling', 'Vomiting'],
        ),
        PetType.cat: PetToxicityInfo(
          level: ToxicityLevel.toxic,
          notes: 'Causes painful oral burning and GI upset.',
          symptoms: ['Oral irritation', 'Drooling', 'Vomiting', 'Difficulty swallowing'],
        ),
        PetType.bird: PetToxicityInfo(
          level: ToxicityLevel.toxic,
          notes: 'Causes irritation of the beak, tongue, and crop.',
          symptoms: ['Beak irritation', 'Regurgitation'],
        ),
      },
    ),
    Plant(
      id: 'oleander',
      commonName: 'Oleander',
      scientificName: 'Nerium oleander',
      alternateNames: ['Rosebay'],
      family: 'Apocynaceae',
      category: 'Outdoor Shrub',
      description: 'Flowering evergreen shrub common in warm climates.',
      toxicParts: ['All parts', 'Flowers', 'Leaves', 'Sap', 'Water'],
      warning: 'EXTREMELY TOXIC — contains cardiac glycosides that can cause fatal heart arrhythmias.',
      safeAlternativeIds: ['hibiscus-rosa', 'camellia', 'snapdragon'],
      toxicityByPet: {
        PetType.dog: PetToxicityInfo(
          level: ToxicityLevel.toxic,
          notes: 'Severe cardiac and gastrointestinal emergency.',
          symptoms: ['Vomiting', 'Slow/irregular heartbeat', 'Weakness', 'Collapse'],
        ),
        PetType.cat: PetToxicityInfo(
          level: ToxicityLevel.toxic,
          notes: 'Life-threatening cardiac toxicity even from small bites.',
          symptoms: ['Vomiting', 'Arrhythmia', 'Lethargy', 'Hypothermia'],
        ),
        PetType.bird: PetToxicityInfo(
          level: ToxicityLevel.toxic,
          notes: 'Fatal cardiac glycosides; strictly prohibited around birds.',
          symptoms: ['Distress', 'Tremors', 'Collapse'],
        ),
      },
    ),
    Plant(
      id: 'tulip',
      commonName: 'Tulip',
      scientificName: 'Tulipa gesneriana',
      alternateNames: ['Garden Tulip'],
      family: 'Liliaceae',
      category: 'Flowering Plant',
      description: 'Popular spring bulb flower; highest toxin concentration is in the bulb.',
      toxicParts: ['Bulbs (most toxic)', 'Stems', 'Leaves'],
      warning: 'Tulip bulbs contain allergenic lactones that cause severe GI upset.',
      safeAlternativeIds: ['african-violet', 'snapdragon', 'marigold'],
      toxicityByPet: {
        PetType.dog: PetToxicityInfo(
          level: ToxicityLevel.toxic,
          notes: 'Digging up and chewing bulbs can cause vomiting, diarrhea, and drooling.',
          symptoms: ['Vomiting', 'Diarrhea', 'Drooling', 'Depression'],
        ),
        PetType.cat: PetToxicityInfo(
          level: ToxicityLevel.toxic,
          notes: 'Causes oral irritation, GI upset, and lethargy.',
          symptoms: ['Vomiting', 'Drooling', 'Diarrhea', 'Loss of appetite'],
        ),
        PetType.bird: PetToxicityInfo(
          level: ToxicityLevel.toxic,
          notes: 'Can cause digestive irritation if nibbled.',
          symptoms: ['Regurgitation', 'Diarrhea'],
        ),
      },
    ),
    Plant(
      id: 'daffodil',
      commonName: 'Daffodil',
      scientificName: 'Narcissus pseudonarcissus',
      alternateNames: ['Jonquil', 'Paperwhite'],
      family: 'Amaryllidaceae',
      category: 'Flowering Plant',
      description: 'Bright yellow spring flower; bulbs are especially dangerous.',
      toxicParts: ['Bulbs', 'Leaves', 'Flowers'],
      warning: 'Contains lycorine which triggers severe vomiting and potential heart arrhythmias.',
      safeAlternativeIds: ['snapdragon', 'marigold', 'moth-orchid'],
      toxicityByPet: {
        PetType.dog: PetToxicityInfo(
          level: ToxicityLevel.toxic,
          notes: 'Causes vomiting, abdominal pain, and in large amounts, cardiac arrhythmias.',
          symptoms: ['Vomiting', 'Salivation', 'Diarrhea', 'Arrhythmia'],
        ),
        PetType.cat: PetToxicityInfo(
          level: ToxicityLevel.toxic,
          notes: 'Toxic bulb and plant tissue cause GI upset and tremors.',
          symptoms: ['Vomiting', 'Diarrhea', 'Tremors', 'Low blood pressure'],
        ),
        PetType.bird: PetToxicityInfo(
          level: ToxicityLevel.toxic,
          notes: 'Contains toxic alkaloids harmful to birds.',
          symptoms: ['Regurgitation', 'Weakness', 'Distress'],
        ),
      },
    ),
    Plant(
      id: 'english-ivy',
      commonName: 'English Ivy',
      scientificName: 'Hedera helix',
      alternateNames: ['Common Ivy'],
      family: 'Araliaceae',
      category: 'Climbing Vine',
      description: 'Evergreen climbing vine grown indoors and on outdoor walls.',
      toxicParts: ['Foliage (more toxic than berries)'],
      warning: 'Contains triterpenoid saponins.',
      safeAlternativeIds: ['boston-fern', 'spider-plant', 'swedish-ivy'],
      toxicityByPet: {
        PetType.dog: PetToxicityInfo(
          level: ToxicityLevel.toxic,
          notes: 'Causes vomiting, abdominal pain, hypersalivation, and diarrhea.',
          symptoms: ['Vomiting', 'Abdominal pain', 'Drooling', 'Diarrhea'],
        ),
        PetType.cat: PetToxicityInfo(
          level: ToxicityLevel.toxic,
          notes: 'Ingestion leads to GI upset and excessive drooling.',
          symptoms: ['Vomiting', 'Drooling', 'Diarrhea'],
        ),
        PetType.bird: PetToxicityInfo(
          level: ToxicityLevel.toxic,
          notes: 'Toxic to birds; avoid using in aviaries or cages.',
          symptoms: ['Diarrhea', 'Regurgitation', 'Lethargy'],
        ),
      },
    ),
    Plant(
      id: 'azalea',
      commonName: 'Azalea',
      scientificName: 'Rhododendron simsii',
      alternateNames: ['Rhododendron'],
      family: 'Ericaceae',
      category: 'Outdoor Shrub',
      description: 'Flowering shrub containing grayanotoxins.',
      toxicParts: ['All parts', 'Leaves', 'Flowers', 'Nectar'],
      warning: 'Even a few leaves can cause serious vomiting, weakness, and cardiovascular effects.',
      safeAlternativeIds: ['camellia', 'hibiscus-rosa', 'african-violet'],
      toxicityByPet: {
        PetType.dog: PetToxicityInfo(
          level: ToxicityLevel.toxic,
          notes: 'Grayanotoxins disrupt sodium channels, affecting heart and GI tract.',
          symptoms: ['Vomiting', 'Diarrhea', 'Weakness', 'Cardiac failure'],
        ),
        PetType.cat: PetToxicityInfo(
          level: ToxicityLevel.toxic,
          notes: 'Severe poisoning risk even from small amounts.',
          symptoms: ['Vomiting', 'Drooling', 'Weakness', 'Collapse'],
        ),
        PetType.bird: PetToxicityInfo(
          level: ToxicityLevel.toxic,
          notes: 'Highly toxic to birds; veterinary emergency.',
          symptoms: ['Distress', 'Weakness', 'Seizures'],
        ),
      },
    ),
    Plant(
      id: 'jade-plant',
      commonName: 'Jade Plant',
      scientificName: 'Crassula ovata',
      alternateNames: ['Money Tree', 'Rubber Plant (Succulent)'],
      family: 'Crassulaceae',
      category: 'Succulent',
      description: 'Popular woody succulent with thick, glossy oval leaves.',
      toxicParts: ['Leaves', 'Stems'],
      warning: 'Exact toxin is unknown, but ingestion causes clear clinical signs in pets.',
      safeAlternativeIds: ['haworthia-zebra', 'echeveria', 'peperomia-obtusifolia'],
      toxicityByPet: {
        PetType.dog: PetToxicityInfo(
          level: ToxicityLevel.toxic,
          notes: 'Can cause vomiting, depression, and incoordination.',
          symptoms: ['Vomiting', 'Depression', 'Incoordination'],
        ),
        PetType.cat: PetToxicityInfo(
          level: ToxicityLevel.toxic,
          notes: 'Causes GI upset, lethargy, and slow heart rate in severe cases.',
          symptoms: ['Vomiting', 'Lethargy', 'Incoordination'],
        ),
        PetType.bird: PetToxicityInfo(
          level: ToxicityLevel.unknown,
          notes: 'Insufficient avian safety data; keep out of reach.',
          symptoms: ['Possible GI upset'],
        ),
      },
    ),
    Plant(
      id: 'rubber-tree',
      commonName: 'Rubber Tree',
      scientificName: 'Ficus elastica',
      alternateNames: ['Indian Rubber Plant'],
      family: 'Moraceae',
      category: 'Houseplant',
      description: 'Indoor tree with large, dark glossy leaves and milky sap.',
      toxicParts: ['Sap', 'Leaves'],
      warning: 'Milky sap causes skin and mucous membrane irritation.',
      safeAlternativeIds: ['money-tree-pachira', 'parlor-palm', 'cast-iron-plant'],
      toxicityByPet: {
        PetType.dog: PetToxicityInfo(
          level: ToxicityLevel.toxic,
          notes: 'Sap irritates mouth and stomach.',
          symptoms: ['Vomiting', 'Drooling', 'Diarrhea', 'Skin irritation'],
        ),
        PetType.cat: PetToxicityInfo(
          level: ToxicityLevel.toxic,
          notes: 'Oral irritation, salivation, and vomiting.',
          symptoms: ['Decreased appetite', 'Drooling', 'Vomiting', 'Diarrhea'],
        ),
        PetType.bird: PetToxicityInfo(
          level: ToxicityLevel.toxic,
          notes: 'Milky sap is irritating to skin, eyes, and crop.',
          symptoms: ['Irritation', 'Regurgitation'],
        ),
      },
    ),
    Plant(
      id: 'fiddle-leaf-fig',
      commonName: 'Fiddle Leaf Fig',
      scientificName: 'Ficus lyrata',
      alternateNames: ['Banjo Fig'],
      family: 'Moraceae',
      category: 'Houseplant',
      description: 'Trendy indoor tree with large violin-shaped leaves.',
      toxicParts: ['Sap', 'Leaves'],
      warning: 'Contains ficin and calcium oxalate crystals in sap.',
      safeAlternativeIds: ['parlor-palm', 'areca-palm', 'cast-iron-plant'],
      toxicityByPet: {
        PetType.dog: PetToxicityInfo(
          level: ToxicityLevel.toxic,
          notes: 'Oral irritation, salivation, and vomiting.',
          symptoms: ['Oral irritation', 'Drooling', 'Vomiting'],
        ),
        PetType.cat: PetToxicityInfo(
          level: ToxicityLevel.toxic,
          notes: 'Causes GI upset and mouth irritation.',
          symptoms: ['Oral irritation', 'Drooling', 'Vomiting'],
        ),
        PetType.bird: PetToxicityInfo(
          level: ToxicityLevel.toxic,
          notes: 'Ficus sap is irritating to birds.',
          symptoms: ['Irritation', 'Appetite loss'],
        ),
      },
    ),
    Plant(
      id: 'lavender',
      commonName: 'Lavender',
      scientificName: 'Lavandula angustifolia',
      alternateNames: ['English Lavender'],
      family: 'Lamiaceae',
      category: 'Herb',
      description: 'Aromatic purple-flowered herb used in gardens and sachets.',
      toxicParts: ['Leaves', 'Flowers', 'Essential oil'],
      warning: 'Contains linalool; essential oils are especially concentrated and dangerous.',
      safeAlternativeIds: ['rosemary', 'basil', 'thyme'],
      toxicityByPet: {
        PetType.dog: PetToxicityInfo(
          level: ToxicityLevel.toxic,
          notes: 'Mild toxicity causing nausea and vomiting in larger amounts.',
          symptoms: ['Nausea', 'Vomiting', 'Loss of appetite'],
        ),
        PetType.cat: PetToxicityInfo(
          level: ToxicityLevel.toxic,
          notes: 'Cats lack liver enzymes to safely process linalool.',
          symptoms: ['Nausea', 'Vomiting', 'Lethargy'],
        ),
        PetType.bird: PetToxicityInfo(
          level: ToxicityLevel.unknown,
          notes: 'Safe in trace dried forms in some aviaries, but essential oils are hazardous. Treat with caution.',
          symptoms: ['Possible respiratory irritation from oils'],
        ),
      },
    ),
    Plant(
      id: 'poinsettia',
      commonName: 'Poinsettia',
      scientificName: 'Euphorbia pulcherrima',
      alternateNames: ['Christmas Star'],
      family: 'Euphorbiaceae',
      category: 'Flowering Plant',
      description: 'Popular holiday plant with bright red bracts and milky sap.',
      toxicParts: ['Milky sap', 'Leaves'],
      warning: 'Mildly toxic — sap irritates mouth and stomach, though rarely fatal.',
      safeAlternativeIds: ['christmas-cactus', 'african-violet', 'moth-orchid'],
      toxicityByPet: {
        PetType.dog: PetToxicityInfo(
          level: ToxicityLevel.toxic,
          notes: 'Generally mild oral and GI irritation.',
          symptoms: ['Drooling', 'Vomiting', 'Mild irritation'],
        ),
        PetType.cat: PetToxicityInfo(
          level: ToxicityLevel.toxic,
          notes: 'Sap irritates mouth, stomach, and eyes.',
          symptoms: ['Drooling', 'Vomiting', 'Oral irritation'],
        ),
        PetType.bird: PetToxicityInfo(
          level: ToxicityLevel.toxic,
          notes: 'Sap can irritate beak, skin, and digestive tract.',
          symptoms: ['Irritation', 'Appetite loss'],
        ),
      },
    ),

    // --- VERIFIED PET-SAFE PLANTS ---
    Plant(
      id: 'spider-plant',
      commonName: 'Spider Plant',
      scientificName: 'Chlorophytum comosum',
      alternateNames: ['Airplane Plant', 'Ribbon Plant'],
      family: 'Asparagaceae',
      category: 'Houseplant',
      description: 'Resilient hanging plant with arching green-and-white striped leaves.',
      toxicParts: [],
      warning: 'Non-toxic, though mild stomach upset can occur if a pet eats a large amount of leaves.',
      toxicityByPet: {
        PetType.dog: PetToxicityInfo(level: ToxicityLevel.safe, notes: 'Non-toxic to dogs.'),
        PetType.cat: PetToxicityInfo(level: ToxicityLevel.safe, notes: 'Non-toxic to cats (mildly enticing to chew).'),
        PetType.bird: PetToxicityInfo(level: ToxicityLevel.safe, notes: 'Non-toxic to birds.'),
      },
    ),
    Plant(
      id: 'boston-fern',
      commonName: 'Boston Fern',
      scientificName: 'Nephrolepis exaltata',
      alternateNames: ['Sword Fern'],
      family: 'Nephrolepidaceae',
      category: 'Fern',
      description: 'Lush, feathery fern ideal for bright indirect light and humid rooms.',
      toxicParts: [],
      toxicityByPet: {
        PetType.dog: PetToxicityInfo(level: ToxicityLevel.safe, notes: 'Non-toxic to dogs.'),
        PetType.cat: PetToxicityInfo(level: ToxicityLevel.safe, notes: 'Non-toxic to cats.'),
        PetType.bird: PetToxicityInfo(level: ToxicityLevel.safe, notes: 'Non-toxic to birds.'),
      },
    ),
    Plant(
      id: 'parlor-palm',
      commonName: 'Parlor Palm',
      scientificName: 'Chamaedorea elegans',
      alternateNames: ['Neanthe Bella Palm'],
      family: 'Arecaceae',
      category: 'Palm',
      description: 'Compact indoor palm that thrives in low to medium light.',
      toxicParts: [],
      toxicityByPet: {
        PetType.dog: PetToxicityInfo(level: ToxicityLevel.safe, notes: 'Non-toxic to dogs.'),
        PetType.cat: PetToxicityInfo(level: ToxicityLevel.safe, notes: 'Non-toxic to cats.'),
        PetType.bird: PetToxicityInfo(level: ToxicityLevel.safe, notes: 'Non-toxic to birds.'),
      },
    ),
    Plant(
      id: 'areca-palm',
      commonName: 'Areca Palm',
      scientificName: 'Dypsis lutescens',
      alternateNames: ['Butterfly Palm', 'Golden Cane Palm'],
      family: 'Arecaceae',
      category: 'Palm',
      description: 'Airy tropical palm with feathery fronds; great safe alternative to sago palm.',
      toxicParts: [],
      toxicityByPet: {
        PetType.dog: PetToxicityInfo(level: ToxicityLevel.safe, notes: 'Non-toxic to dogs.'),
        PetType.cat: PetToxicityInfo(level: ToxicityLevel.safe, notes: 'Non-toxic to cats.'),
        PetType.bird: PetToxicityInfo(level: ToxicityLevel.safe, notes: 'Non-toxic to birds.'),
      },
    ),
    Plant(
      id: 'calathea-orbifolia',
      commonName: 'Calathea Orbifolia',
      scientificName: 'Goeppertia orbifolia',
      alternateNames: ['Prayer Plant (Round-Leaf)'],
      family: 'Marantaceae',
      category: 'Houseplant',
      description: 'Striking large round leaves with silvery-green stripes.',
      toxicParts: [],
      toxicityByPet: {
        PetType.dog: PetToxicityInfo(level: ToxicityLevel.safe, notes: 'Non-toxic to dogs.'),
        PetType.cat: PetToxicityInfo(level: ToxicityLevel.safe, notes: 'Non-toxic to cats.'),
        PetType.bird: PetToxicityInfo(level: ToxicityLevel.safe, notes: 'Non-toxic to birds.'),
      },
    ),
    Plant(
      id: 'prayer-plant',
      commonName: 'Prayer Plant',
      scientificName: 'Maranta leuconeura',
      alternateNames: ['Rabbit\'s Foot Plant'],
      family: 'Marantaceae',
      category: 'Houseplant',
      description: 'Colorful foliage plant whose leaves fold upward at night.',
      toxicParts: [],
      toxicityByPet: {
        PetType.dog: PetToxicityInfo(level: ToxicityLevel.safe, notes: 'Non-toxic to dogs.'),
        PetType.cat: PetToxicityInfo(level: ToxicityLevel.safe, notes: 'Non-toxic to cats.'),
        PetType.bird: PetToxicityInfo(level: ToxicityLevel.safe, notes: 'Non-toxic to birds.'),
      },
    ),
    Plant(
      id: 'african-violet',
      commonName: 'African Violet',
      scientificName: 'Saintpaulia ionantha',
      alternateNames: ['Usambara Violet'],
      family: 'Gesneriaceae',
      category: 'Flowering Plant',
      description: 'Compact blooming houseplant with fuzzy leaves and cheerful flowers.',
      toxicParts: [],
      toxicityByPet: {
        PetType.dog: PetToxicityInfo(level: ToxicityLevel.safe, notes: 'Non-toxic to dogs.'),
        PetType.cat: PetToxicityInfo(level: ToxicityLevel.safe, notes: 'Non-toxic to cats.'),
        PetType.bird: PetToxicityInfo(level: ToxicityLevel.safe, notes: 'Non-toxic to birds.'),
      },
    ),
    Plant(
      id: 'moth-orchid',
      commonName: 'Moth Orchid',
      scientificName: 'Phalaenopsis aphrodite',
      alternateNames: ['Phalaenopsis Orchid'],
      family: 'Orchidaceae',
      category: 'Flowering Plant',
      description: 'Elegant long-blooming orchid safe for curious pets.',
      toxicParts: [],
      toxicityByPet: {
        PetType.dog: PetToxicityInfo(level: ToxicityLevel.safe, notes: 'Non-toxic to dogs.'),
        PetType.cat: PetToxicityInfo(level: ToxicityLevel.safe, notes: 'Non-toxic to cats.'),
        PetType.bird: PetToxicityInfo(level: ToxicityLevel.safe, notes: 'Non-toxic to birds.'),
      },
    ),
    Plant(
      id: 'christmas-cactus',
      commonName: 'Christmas Cactus',
      scientificName: 'Schlumbergera bridgesii',
      alternateNames: ['Holiday Cactus'],
      family: 'Cactaceae',
      category: 'Succulent',
      description: 'Spineless epiphytic cactus with vibrant winter blooms.',
      toxicParts: [],
      toxicityByPet: {
        PetType.dog: PetToxicityInfo(level: ToxicityLevel.safe, notes: 'Non-toxic to dogs.'),
        PetType.cat: PetToxicityInfo(level: ToxicityLevel.safe, notes: 'Non-toxic to cats.'),
        PetType.bird: PetToxicityInfo(level: ToxicityLevel.safe, notes: 'Non-toxic to birds.'),
      },
    ),
    Plant(
      id: 'peperomia-obtusifolia',
      commonName: 'Baby Rubber Plant',
      scientificName: 'Peperomia obtusifolia',
      alternateNames: ['American Rubber Plant'],
      family: 'Piperaceae',
      category: 'Houseplant',
      description: 'Compact succulent-like plant with thick round green leaves.',
      toxicParts: [],
      toxicityByPet: {
        PetType.dog: PetToxicityInfo(level: ToxicityLevel.safe, notes: 'Non-toxic to dogs.'),
        PetType.cat: PetToxicityInfo(level: ToxicityLevel.safe, notes: 'Non-toxic to cats.'),
        PetType.bird: PetToxicityInfo(level: ToxicityLevel.safe, notes: 'Non-toxic to birds.'),
      },
    ),
    Plant(
      id: 'haworthia-zebra',
      commonName: 'Zebra Haworthia',
      scientificName: 'Haworthiopsis attenuata',
      alternateNames: ['Zebra Plant'],
      family: 'Asphodelaceae',
      category: 'Succulent',
      description: 'Small striped succulent often recommended as a safe aloe alternative.',
      toxicParts: [],
      toxicityByPet: {
        PetType.dog: PetToxicityInfo(level: ToxicityLevel.safe, notes: 'Non-toxic to dogs.'),
        PetType.cat: PetToxicityInfo(level: ToxicityLevel.safe, notes: 'Non-toxic to cats.'),
        PetType.bird: PetToxicityInfo(level: ToxicityLevel.safe, notes: 'Non-toxic to birds.'),
      },
    ),
    Plant(
      id: 'echeveria',
      commonName: 'Echeveria',
      scientificName: 'Echeveria elegans',
      alternateNames: ['Mexican Snowball', 'Hen and Chicks'],
      family: 'Crassulaceae',
      category: 'Succulent',
      description: 'Rosette-forming succulent ideal for bright windowsills.',
      toxicParts: [],
      toxicityByPet: {
        PetType.dog: PetToxicityInfo(level: ToxicityLevel.safe, notes: 'Non-toxic to dogs.'),
        PetType.cat: PetToxicityInfo(level: ToxicityLevel.safe, notes: 'Non-toxic to cats.'),
        PetType.bird: PetToxicityInfo(level: ToxicityLevel.safe, notes: 'Non-toxic to birds.'),
      },
    ),
    Plant(
      id: 'cast-iron-plant',
      commonName: 'Cast Iron Plant',
      scientificName: 'Aspidistra elatior',
      alternateNames: ['Barroom Plant'],
      family: 'Asparagaceae',
      category: 'Houseplant',
      description: 'Extremely tough low-light foliage plant with dark green leaves.',
      toxicParts: [],
      toxicityByPet: {
        PetType.dog: PetToxicityInfo(level: ToxicityLevel.safe, notes: 'Non-toxic to dogs.'),
        PetType.cat: PetToxicityInfo(level: ToxicityLevel.safe, notes: 'Non-toxic to cats.'),
        PetType.bird: PetToxicityInfo(level: ToxicityLevel.safe, notes: 'Non-toxic to birds.'),
      },
    ),
    Plant(
      id: 'money-tree-pachira',
      commonName: 'Money Tree',
      scientificName: 'Pachira aquatica',
      alternateNames: ['Guiana Chestnut', 'Malabar Chestnut'],
      family: 'Malvaceae',
      category: 'Houseplant',
      description: 'Braided-trunk indoor tree with palmate glossy green leaves.',
      toxicParts: [],
      toxicityByPet: {
        PetType.dog: PetToxicityInfo(level: ToxicityLevel.safe, notes: 'Non-toxic to dogs.'),
        PetType.cat: PetToxicityInfo(level: ToxicityLevel.safe, notes: 'Non-toxic to cats.'),
        PetType.bird: PetToxicityInfo(level: ToxicityLevel.safe, notes: 'Non-toxic to birds.'),
      },
    ),
    Plant(
      id: 'basil',
      commonName: 'Sweet Basil',
      scientificName: 'Ocimum basilicum',
      alternateNames: ['Garden Basil'],
      family: 'Lamiaceae',
      category: 'Herb',
      description: 'Fragrant culinary herb commonly grown on kitchen windowsills.',
      toxicParts: [],
      toxicityByPet: {
        PetType.dog: PetToxicityInfo(level: ToxicityLevel.safe, notes: 'Non-toxic to dogs.'),
        PetType.cat: PetToxicityInfo(level: ToxicityLevel.safe, notes: 'Non-toxic to cats.'),
        PetType.bird: PetToxicityInfo(level: ToxicityLevel.safe, notes: 'Non-toxic to birds.'),
      },
    ),
    Plant(
      id: 'rosemary',
      commonName: 'Rosemary',
      scientificName: 'Salvia rosmarinus',
      alternateNames: ['Rosmarinus officinalis'],
      family: 'Lamiaceae',
      category: 'Herb',
      description: 'Woody Mediterranean herb safe for kitchen gardens around pets.',
      toxicParts: [],
      toxicityByPet: {
        PetType.dog: PetToxicityInfo(level: ToxicityLevel.safe, notes: 'Non-toxic to dogs.'),
        PetType.cat: PetToxicityInfo(level: ToxicityLevel.safe, notes: 'Non-toxic to cats.'),
        PetType.bird: PetToxicityInfo(level: ToxicityLevel.safe, notes: 'Non-toxic to birds.'),
      },
    ),
  ];

  static Plant? findById(String id) {
    try {
      return plants.firstWhere((p) => p.id == id);
    } catch (_) {
      return null;
    }
  }

  static Plant? findByScientificOrCommonName(String name) {
    final normalized = name.trim().toLowerCase();
    if (normalized.isEmpty) return null;
    for (final plant in plants) {
      if (plant.scientificName.toLowerCase() == normalized ||
          plant.commonName.toLowerCase() == normalized) {
        return plant;
      }
    }
    for (final plant in plants) {
      if (normalized.contains(plant.scientificName.toLowerCase()) ||
          plant.scientificName.toLowerCase().contains(normalized) ||
          normalized.contains(plant.commonName.toLowerCase()) ||
          plant.alternateNames.any((a) => a.toLowerCase() == normalized)) {
        return plant;
      }
    }
    return null;
  }

  static List<Plant> safeAlternativesFor(Plant plant) {
    final matched = plant.safeAlternativeIds
        .map(findById)
        .whereType<Plant>()
        .toList();
    if (matched.isNotEmpty) return matched;
    return plants
        .where((p) =>
            p.id != plant.id &&
            p.levelFor(PetType.dog) == ToxicityLevel.safe &&
            p.levelFor(PetType.cat) == ToxicityLevel.safe &&
            p.levelFor(PetType.bird) == ToxicityLevel.safe)
        .take(3)
        .toList();
  }

  static List<Plant> get universallySafePlants => plants
      .where((p) =>
          p.levelFor(PetType.dog) == ToxicityLevel.safe &&
          p.levelFor(PetType.cat) == ToxicityLevel.safe &&
          p.levelFor(PetType.bird) == ToxicityLevel.safe)
      .toList();
}
