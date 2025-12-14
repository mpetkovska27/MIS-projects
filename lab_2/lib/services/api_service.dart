import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/category_model.dart';
import '../models/meal_model.dart';

class ApiService {
  static const String baseUrl = 'https://www.themealdb.com/api/json/v1/1';
  // 1. Fetch list of categories
  static Future<List<Category>> fetchCategories() async {
    final response = await http.get(Uri.parse('$baseUrl/categories.php'));

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      final categoriesList = data['categories'] as List;
      return categoriesList.map((json) => Category.fromJson(json)).toList();
    } else {
      throw Exception('Error loading categories');
    }
  }
  // 2. Fetch meals by category
  static Future<List<Meal>> fetchMealsByCategory(String category) async {
    final response = await http.get(
        Uri.parse('$baseUrl/filter.php?c=${Uri.encodeComponent(category)}')
    );

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      final mealsList = data['meals'] as List?;

      if (mealsList == null) return [];

      return mealsList.map((json) => Meal(
        id: json['idMeal'],
        name: json['strMeal'],
        thumbnail: json['strMealThumb'],
      )).toList();
    } else {
      throw Exception('Error loading meal');
    }
  }
// 3. Search meals by name
  static Future<List<Meal>> searchMeals(String query) async {
    final response = await http.get(
        Uri.parse('$baseUrl/search.php?s=${Uri.encodeComponent(query)}')
    );

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      final mealsList = data['meals'] as List?;

      if (mealsList == null) return [];
      return mealsList.map((json) => Meal.fromJson(json)).toList();
    } else {
      throw Exception('Error loading search results');
    }
  }
// 4. Fetch meal details
  static Future<Meal> fetchMealDetails(String mealId) async {
    final response = await http.get(
        Uri.parse('$baseUrl/lookup.php?i=$mealId')
    );

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      final mealsList = data['meals'] as List?;

      if (mealsList == null || mealsList.isEmpty) {
        throw Exception('Meal not found');
      }

      return Meal.fromJson(mealsList[0]);
    } else {
      throw Exception('Error loading details for meal ID $mealId');
    }
  }
// 5. Fetch a random meal
  static Future<Meal> fetchRandomMeal() async {
    final response = await http.get(Uri.parse('$baseUrl/random.php'));

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      final mealsList = data['meals'] as List?;

      if (mealsList == null || mealsList.isEmpty) {
        throw Exception('Error loading random meal');
      }

      return Meal.fromJson(mealsList[0]);
    } else {
      throw Exception('Error loading random meal');
    }
  }
}