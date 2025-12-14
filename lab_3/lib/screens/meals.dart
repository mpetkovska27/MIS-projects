import 'package:flutter/material.dart';
import '../models/meal_model.dart';
import '../services/api_service.dart';
import '../services/favorites_service.dart';
import '../widgets/meal_card.dart';

class MealsScreen extends StatefulWidget {
  const MealsScreen({Key? key}) : super(key: key);

  @override
  State<MealsScreen> createState() => _MealsScreenState();
}

class _MealsScreenState extends State<MealsScreen> {
  String? _categoryName;
  List<Meal> _meals = [];
  List<Meal> _displayedMeals = [];
  bool _isLoading = true;
  final TextEditingController _searchController = TextEditingController();
  bool _isSearching = false;
  bool _hasLoadedArgs = false;
  final String _userId = 'user_123';
  Set<String> _favoriteIds = {};

  @override
  void initState() {
    super.initState();
    _searchController.addListener(_onSearchChanged);
    _loadFavoriteIds();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_hasLoadedArgs) {
      final args = ModalRoute.of(context)?.settings.arguments;
      _categoryName = args as String?;
      _hasLoadedArgs = true;
      if (_categoryName != null) {
        _loadMeals();
      }
    }
  }

  Future<void> _loadFavoriteIds() async {
    final ids = await FavoritesService.getFavoriteMealIds(_userId);
    setState(() => _favoriteIds = ids.toSet());
  }

  Future<void> _loadMeals() async {
    if (_categoryName == null) return;
    try {
      setState(() {
        _isLoading = true;
      });
      final meals = await ApiService.fetchMealsByCategory(_categoryName!);
      setState(() {
        _meals = meals;
        _displayedMeals = meals;
        _isLoading = false;
      });
    } catch (e) {
      setState(() {
        _isLoading = false;
      });
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error: $e')),
        );
      }
    }
  }

  void _onSearchChanged() {
    final query = _searchController.text.trim();
    if (query.isEmpty) {
      setState(() {
        _displayedMeals = _meals;
        _isSearching = false;
      });
      return;
    }
    setState(() {
      _isSearching = true;
      _displayedMeals = [];
    });
    ApiService.searchMeals(query).then((results) {
      if (mounted) {
        setState(() {
          _displayedMeals = results;
          _isSearching = false;
        });
      }
    }).catchError((error) {
      if (mounted) {
        setState(() {
          _displayedMeals = [];
          _isSearching = false;
        });
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Search error: $error')),
        );
      }
    });
  }

  Future<void> _toggleFavorite(Meal meal) async {
    final isFavorite = _favoriteIds.contains(meal.id);
    if (isFavorite) {
      await FavoritesService.removeFavorite(_userId, meal.id);
    } else {
      await FavoritesService.addFavorite(_userId, meal);
    }
    _loadFavoriteIds();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_categoryName ?? 'Meals'),
        actions: [
          IconButton(
            icon: const Icon(Icons.favorite),
            onPressed: () {
              Navigator.pushNamed(context, '/favorites');
            },
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: TextField(
              controller: _searchController,
              decoration: InputDecoration(
                hintText: 'Search meals...',
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
          ),
          Expanded(
            child: _isLoading
                ? const Center(child: CircularProgressIndicator())
                : _isSearching && _displayedMeals.isEmpty
                ? const Center(child: CircularProgressIndicator())
                : _displayedMeals.isEmpty
                ? const Center(child: Text('No meals found'))
                : GridView.builder(
              padding: const EdgeInsets.all(8.0),
              gridDelegate:
              const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 8,
                mainAxisSpacing: 8,
                childAspectRatio: 0.75,
              ),
              itemCount: _displayedMeals.length,
              itemBuilder: (context, index) {
                final meal = _displayedMeals[index];
                return MealCard(
                  meal: meal,
                  isFavorite: _favoriteIds.contains(meal.id),
                  onTap: () {
                    Navigator.pushNamed(
                      context,
                      '/meal-detail',
                      arguments: meal.id,
                    );
                  },
                  onFavoriteToggle: () => _toggleFavorite(meal),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}