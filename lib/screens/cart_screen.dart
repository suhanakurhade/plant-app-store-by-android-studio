import 'package:flutter/material.dart';
import '../models/plant_model.dart';

class CartScreen extends StatelessWidget {
  final List<Plant> items;
  final void Function(Plant) onRemove;

  const CartScreen({
    super.key,
    required this.items,
    required this.onRemove,
  });

  double get total {
    // extract numeric value from price string like "$25.99"
    double parse(String s) =>
        double.tryParse(s.replaceAll(RegExp(r'[^\d\.]'), '')) ?? 0.0;
    return items.fold(0.0, (sum, p) => sum + parse(p.price));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Your Cart')),
      body: items.isEmpty
          ? const Center(child: Text('Your cart is empty'))
          : Column(
        children: [
          Expanded(
            child: ListView.separated(
              itemCount: items.length,
              separatorBuilder: (_, __) => const Divider(height: 1),
              itemBuilder: (_, i) {
                final p = items[i];
                return ListTile(
                  leading: CircleAvatar(
                    backgroundImage: AssetImage(p.imagePath),
                    onBackgroundImageError: (_, __) {},
                  ),
                  title: Text(p.name),
                  subtitle: Text(p.price),
                  trailing: IconButton(
                    icon: const Icon(Icons.delete_outline),
                    onPressed: () => onRemove(p),
                  ),
                );
              },
            ),
          ),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.surfaceContainerHighest,
              border: Border(top: BorderSide(color: Colors.grey.shade300)),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    'Total: \$${total.toStringAsFixed(2)}',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                FilledButton(
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Checkout coming soon!')),
                    );
                  },
                  child: const Text('Checkout'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
