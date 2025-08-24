import 'package:flutter/material.dart';
import '../models/plant_model.dart';
import '../widgets/plant_card.dart';
import '../widgets/category_chip.dart';
import 'plant_detail_screen.dart';

class HomeScreen extends StatefulWidget {
  final List<Plant> allPlants;
  final bool Function(Plant) isFavorite;
  final void Function(Plant) onToggleFavorite;
  final void Function(Plant) onAddToCart;
  final VoidCallback onOpenCart;
  final VoidCallback onOpenWishlist;

  const HomeScreen({
    super.key,
    required this.allPlants,
    required this.isFavorite,
    required this.onToggleFavorite,
    required this.onAddToCart,
    required this.onOpenCart,
    required this.onOpenWishlist,
  });

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String _selectedCategory = uniqueCategories.first; // 'All'
  String _search = '';

  List<Plant> get _filtered {
    final base = _selectedCategory == 'All'
        ? widget.allPlants
        : widget.allPlants.where((p) => p.category == _selectedCategory);
    if (_search.trim().isEmpty) return base.toList();
    final q = _search.toLowerCase();
    return base.where((p) => p.name.toLowerCase().contains(q)).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Plant Shop'),
        actions: [
          IconButton(
            tooltip: 'Wishlist',
            onPressed: widget.onOpenWishlist,
            icon: const Icon(Icons.favorite_border),
          ),
          IconButton(
            tooltip: 'Cart',
            onPressed: widget.onOpenCart,
            icon: const Icon(Icons.shopping_cart_outlined),
          ),
        ],
      ),
      body: Column(
        children: [
          // greeting + search
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Hello Mia 👋',
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                    )),
                const SizedBox(height: 8),
                TextField(
                  decoration: InputDecoration(
                    hintText: 'Search plants...',
                    prefixIcon: const Icon(Icons.search),
                    filled: true,
                    fillColor: Colors.grey[200],
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(14),
                      borderSide: BorderSide.none,
                    ),
                  ),
                  onChanged: (v) => setState(() => _search = v),
                ),
              ],
            ),
          ),

          // categories
          SizedBox(
            height: 46,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 10),
              itemCount: uniqueCategories.length,
              itemBuilder: (_, i) {
                final label = uniqueCategories[i];
                return CategoryChip(
                  label: label,
                  isSelected: label == _selectedCategory,
                  onSelected: () => setState(() => _selectedCategory = label),
                );
              },
            ),
          ),

          // grid
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(8),
              child: GridView.builder(
                itemCount: _filtered.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 10,
                  mainAxisSpacing: 10,
                  childAspectRatio: 0.72,
                ),
                itemBuilder: (_, i) {
                  final plant = _filtered[i];
                  return PlantCard(
                    plant: plant,
                    isFavorite: widget.isFavorite(plant),
                    onToggleFavorite: () => widget.onToggleFavorite(plant),
                    onTap: () {
                      Navigator.of(context).pushNamed(
                        PlantDetailScreen.routeName,
                        arguments: plant,
                      );
                    },
                  );
                },
              ),
            ),
          ),

          // free shipping banner
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 4, 16, 14),
            child: Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: Colors.green[100],
                borderRadius: BorderRadius.circular(14),
              ),
              child: Row(
                children: [
                  const Icon(Icons.local_shipping, size: 28, color: Colors.green),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      'Free shipping on orders over \$50',
                      style: TextStyle(
                        color: Colors.green[900],
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.green),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
