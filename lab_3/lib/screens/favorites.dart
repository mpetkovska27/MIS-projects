import 'package:flutter/material.dart';
import '../models/meal_model.dart';
import '../services/favorites_service.dart';
import '../services/api_service.dart';
import '../widgets/meal_card.dart';

class FavoritesScreen extends StatefulWidget {
  const FavoritesScreen({Key? key}) : super(key: key);

  @override
  State<FavoritesScreen> createState() => _FavoritesScreenState();
}

class _FavoritesScreenState extends State<FavoritesScreen> {
  final String _userId = 'user_123';
  List<Meal> _favoriteMeals = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadFavorites();
  }

  Future<void> _loadFavorites() async {
    setState(() => _isLoading = true);
    try {
      final favorites = await FavoritesService.getFavorites(_userId).first;
      final mealIds = favorites.map((f) => f['mealId'] as String).toList();
      final meals = <Meal>[];
      for (final mealId in mealIds) {
        try {
          final meal = await ApiService.fetchMealDetails(mealId);
          meals.add(meal);
        } catch (e) {
          print('Error loading meal $mealId: $e');
        }
      }
      setState(() {
        _favoriteMeals = meals;
        _isLoading = false;
      });
    } catch (e) {
      setState(() => _isLoading = false);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error loading favorites: $e')),
        );
      }
    }
  }

  Future<void> _removeFavorite(Meal meal) async {
    await FavoritesService.removeFavorite(_userId, meal.id);
    _loadFavorites();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Favorite Recipes'),
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : _favoriteMeals.isEmpty
          ? const Center(
        child: Text(
          'No favorite recipes yet',
          style: TextStyle(fontSize: 18),
        ),
      )
          : GridView.builder(
        padding: const EdgeInsets.all(8.0),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 8,
          mainAxisSpacing: 8,
          childAspectRatio: 0.75,
        ),
        itemCount: _favoriteMeals.length,
        itemBuilder: (context, index) {
          final meal = _favoriteMeals[index];
          return MealCard(
            meal: meal,
            isFavorite: true,
            onTap: () {
              Navigator.pushNamed(
                context,
                '/meal-detail',
                arguments: meal.id,
              );
            },
            onFavoriteToggle: () => _removeFavorite(meal),
          );
        },
      ),
    );
  }
}