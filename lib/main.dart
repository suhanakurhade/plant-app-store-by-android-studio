import 'package:flutter/material.dart';
import 'models/plant_model.dart';
import 'screens/home_screen.dart';
import 'screens/plant_detail_screen.dart';
import 'screens/cart_screen.dart';
import 'screens/wishlist_screen.dart';

void main() => runApp(const MyApp());

class MyApp extends StatefulWidget {
  const MyApp({super.key});
  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  final Set<String> _favoriteIds = {};
  final List<Plant> _cart = [];

  void toggleFavorite(Plant p) {
    setState(() {
      if (_favoriteIds.contains(p.id)) {
        _favoriteIds.remove(p.id);
      } else {
        _favoriteIds.add(p.id);
      }
    });
  }

  bool isFavorite(Plant p) => _favoriteIds.contains(p.id);

  void addToCart(Plant p) {
    setState(() => _cart.add(p));
  }

  void removeFromCart(Plant p) {
    setState(() => _cart.remove(p));
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Plant Shop',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.green),
        appBarTheme: const AppBarTheme(centerTitle: true),
        cardTheme: CardTheme(
          color: Colors.white,
          elevation: 4,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ),
      ), // ✅ properly closes ThemeData

      home: HomeScreen(
        allPlants: allPlants,
        isFavorite: isFavorite,
        onToggleFavorite: toggleFavorite,
        onAddToCart: addToCart,
        onOpenCart: () {
          Navigator.of(context).push(MaterialPageRoute(
            builder: (_) => CartScreen(
              items: _cart,
              onRemove: removeFromCart,
            ),
          ));
        },
        onOpenWishlist: () {
          Navigator.of(context).push(MaterialPageRoute(
            builder: (_) => WishlistScreen(
              favorites: allPlants
                  .where((p) => _favoriteIds.contains(p.id))
                  .toList(),
              isFavorite: isFavorite,
              onToggleFavorite: toggleFavorite,
              onAddToCart: addToCart,
            ),
          ));
        },
      ),

      onGenerateRoute: (settings) {
        if (settings.name == PlantDetailScreen.routeName) {
          final plant = settings.arguments as Plant;
          return MaterialPageRoute(
            builder: (_) => PlantDetailScreen(
              plant: plant,
              isFavorite: isFavorite(plant),
              onToggleFavorite: () => toggleFavorite(plant),
              onAddToCart: () => addToCart(plant),
            ),
          );
        }
        return null;
      },
    );
  }
}
