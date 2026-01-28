import 'package:shared_preferences/shared_preferences.dart';

class FavoriteService {
  static const String _favoritesKey = 'favorites';

  // Ajouter un produit aux favoris
  static Future<void> addToFavorites(String productId) async {
    final prefs = await SharedPreferences.getInstance();
    final favorites = await getFavorites();

    if (!favorites.contains(productId)) {
      favorites.add(productId);
      await prefs.setStringList(_favoritesKey, favorites);
    }
  }

  // Supprimer un produit des favoris
  static Future<void> removeFromFavorites(String productId) async {
    final prefs = await SharedPreferences.getInstance();
    final favorites = await getFavorites();

    if (favorites.contains(productId)) {
      favorites.remove(productId);
      await prefs.setStringList(_favoritesKey, favorites);
    }
  }

  // Obtenir la liste des IDs des produits favoris
  static Future<List<String>> getFavorites() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getStringList(_favoritesKey) ?? [];
  }

  // Vérifier si un produit est dans les favoris
  static Future<bool> isFavorite(String productId) async {
    final favorites = await getFavorites();
    return favorites.contains(productId);
  }

  // Vider tous les favoris
  static Future<void> clearFavorites() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_favoritesKey);
  }
}
