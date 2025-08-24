import 'package:flutter/material.dart';
import '../models/plant_model.dart';

class WishlistScreen extends StatelessWidget {
  final List<Plant> favorites;
  final bool Function(Plant) isFavorite;
  final void Function(Plant) onToggleFavorite;
  final void Function(Plant) onAddToCart;

  const WishlistScreen({
    super.key,
    required this.favorites,
    required this.isFavorite,
    required this.onToggleFavorite,
    required this.onAddToCart,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Wishlist')),
      body: favorites.isEmpty
          ? const Center(child: Text('No favorites yet'))
          : ListView.separated(
        itemCount: favorites.length,
        separatorBuilder: (_, __) => const Divider(height: 1),
        itemBuilder: (_, i) {
          final p = favorites[i];
          return ListTile(
            leading: CircleAvatar(
              backgroundImage: AssetImage(p.imagePath),
              onBackgroundImageError: (_, __) {},
            ),
            title: Text(p.name),
            subtitle: Text(p.price),
            trailing: Wrap(
              spacing: 6,
              children: [
                IconButton(
                  icon: Icon(
                    isFavorite(p) ? Icons.favorite : Icons.favorite_border,
                    color: Colors.red,
                  ),
                  onPressed: () => onToggleFavorite(p),
                ),
                IconButton(
                  icon: const Icon(Icons.add_shopping_cart),
                  onPressed: () => onAddToCart(p),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
