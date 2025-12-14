import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/meal_model.dart';

class FavoritesService {
  static final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  static const String _collection = 'favorites';

  static Future<void> addFavorite(String userId, Meal meal) async {
    await _firestore.collection(_collection).doc('${userId}_${meal.id}').set({
      'userId': userId,
      'mealId': meal.id,
      'mealName': meal.name,
      'mealThumbnail': meal.thumbnail,
      'addedAt': FieldValue.serverTimestamp(),
    });
  }

  static Future<void> removeFavorite(String userId, String mealId) async {
    await _firestore.collection(_collection).doc('${userId}_$mealId').delete();
  }

  static Future<bool> isFavorite(String userId, String mealId) async {
    final doc = await _firestore.collection(_collection).doc('${userId}_$mealId').get();
    return doc.exists;
  }

  static Future<List<String>> getFavoriteMealIds(String userId) async {
    final snapshot = await _firestore
        .collection(_collection)
        .where('userId', isEqualTo: userId)
        .get();
    return snapshot.docs.map((doc) => doc.data()['mealId'] as String).toList();
  }

  static Stream<List<Map<String, dynamic>>> getFavorites(String userId) {
    return _firestore
        .collection(_collection)
        .where('userId', isEqualTo: userId)
        .orderBy('addedAt', descending: true)
        .snapshots()
        .map((snapshot) => snapshot.docs.map((doc) => doc.data()).toList());
  }
}