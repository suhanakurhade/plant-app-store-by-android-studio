class Plant {
  final String id;
  final String name;
  final String category; // e.g. Indoor, Outdoor, Succulents, Flowering
  final String price;    // display-ready string like "$19.99"
  final String imagePath;
  final String description;

  const Plant({
    required this.id,
    required this.name,
    required this.category,
    required this.price,
    required this.imagePath,
    required this.description,
  });
}

// --- sample data ---
final List<Plant> allPlants = [
  Plant(
    id: 'p1',
    name: 'Monstera',
    category: 'Indoor',
    price: '\$25.99',
    imagePath: 'assets/images/plant1.png',
    description: 'Iconic houseplant with fenestrated leaves. Bright, indirect light.',
  ),
  Plant(
    id: 'p2',
    name: 'Snake Plant',
    category: 'Indoor',
    price: '\$18.50',
    imagePath: 'assets/images/plant2.png',
    description: 'Hardy, air-purifying, tolerates low light and irregular watering.',
  ),
  Plant(
    id: 'p3',
    name: 'Fiddle Leaf Fig',
    category: 'Indoor',
    price: '\$45.00',
    imagePath: 'assets/images/plant3.png',
    description: 'Statement plant. Needs bright, filtered light and consistent care.',
  ),
  Plant(
    id: 'p4',
    name: 'Succulent Mix',
    category: 'Succulents',
    price: '\$15.75',
    imagePath: 'assets/images/plant4.png',
    description: 'Drought-tolerant mix. Lots of sun, minimal watering.',
  ),
  Plant(
    id: 'p5',
    name: 'Rose Bush',
    category: 'Outdoor',
    price: '\$22.00',
    imagePath: 'assets/images/plant5.png',
    description: 'Classic outdoor blooms. Full sun and regular pruning.',
  ),
  Plant(
    id: 'p6',
    name: 'Peace Lily',
    category: 'Indoor',
    price: '\$19.50',
    imagePath: 'assets/images/plant6.png',
    description: 'Elegant white flowers. Filtered light and moist soil.',
  ),
  Plant(
    id: 'p7',
    name: 'Spider Plant',
    category: 'Indoor',
    price: '\$12.99',
    imagePath: 'assets/images/plant7.png',
    description: 'Easy-care plantlets. Bright, indirect light.',
  ),
  Plant(
    id: 'p8',
    name: 'Orchid',
    category: 'Flowering',
    price: '\$30.00',
    imagePath: 'assets/images/plant8.png',
    description: 'Exotic blooms. High humidity and indirect light.',
  ),
  Plant(
    id: 'p9',
    name: 'Bonsai Tree',
    category: 'Specialty',
    price: '\$55.00',
    imagePath: 'assets/images/plant9.png',
    description: 'Miniature artistry. Careful watering and pruning.',
  ),
];

final List<String> uniqueCategories = [
  'All',
  ...{
    for (final p in allPlants) p.category
  }
].toList();
