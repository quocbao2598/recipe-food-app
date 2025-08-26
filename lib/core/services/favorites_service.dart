import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';

class FavoritesService {
  static const String _favoritesKey = 'favorite_meals';
  
  static Future<List<String>> getFavorites() async {
    final prefs = await SharedPreferences.getInstance();
    final favoritesJson = prefs.getStringList(_favoritesKey) ?? [];
    return favoritesJson;
  }
  
  static Future<bool> isFavorite(String mealId) async {
    final favorites = await getFavorites();
    return favorites.contains(mealId);
  }
  
  static Future<void> addToFavorites(String mealId) async {
    final prefs = await SharedPreferences.getInstance();
    final favorites = await getFavorites();
    if (!favorites.contains(mealId)) {
      favorites.add(mealId);
      await prefs.setStringList(_favoritesKey, favorites);
    }
  }
  
  static Future<void> removeFromFavorites(String mealId) async {
    final prefs = await SharedPreferences.getInstance();
    final favorites = await getFavorites();
    favorites.remove(mealId);
    await prefs.setStringList(_favoritesKey, favorites);
  }
  
  static Future<void> toggleFavorite(String mealId) async {
    final isFav = await isFavorite(mealId);
    if (isFav) {
      await removeFromFavorites(mealId);
    } else {
      await addToFavorites(mealId);
    }
  }
}
