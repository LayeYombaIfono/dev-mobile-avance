import 'package:flutter/foundation.dart';
import '../services/local/favorite_service.dart';
import '../models/product.dart';

class FavoriteProvider with ChangeNotifier {
  Set<String> _favoriteIds = {};
  Map<String, Product> _favoriteProducts = {};
  bool _isLoading = false;
  String? _error;

  Set<String> get favoriteIds => _favoriteIds;
  Map<String, Product> get favoriteProducts => _favoriteProducts;
  bool get isLoading => _isLoading;
  String? get error => _error;

  // Charger les favoris depuis le stockage local
  Future<void> loadFavorites() async {
    try {
      _isLoading = true;
      _error = null;
      notifyListeners();

      _favoriteIds = (await FavoriteService.getFavorites()).toSet();
      
      if (kDebugMode) {
        print('Favoris chargés: ${_favoriteIds.length}');
      }
    } catch (e) {
      _error = 'Erreur lors du chargement des favoris: $e';
      if (kDebugMode) {
        print(_error);
      }
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // Ajouter un produit aux favoris
  Future<void> addToFavorites(String productId) async {
    try {
      await FavoriteService.addToFavorites(productId);
      _favoriteIds.add(productId);
      notifyListeners();
      
      if (kDebugMode) {
        print('Produit ajouté aux favoris: $productId');
      }
    } catch (e) {
      _error = 'Erreur lors de l\'ajout aux favoris: $e';
      if (kDebugMode) {
        print(_error);
      }
      rethrow;
    }
  }

  // Supprimer un produit des favoris
  Future<void> removeFromFavorites(String productId) async {
    try {
      await FavoriteService.removeFromFavorites(productId);
      _favoriteIds.remove(productId);
      notifyListeners();
      
      if (kDebugMode) {
        print('Produit retiré des favoris: $productId');
      }
    } catch (e) {
      _error = 'Erreur lors de la suppression des favoris: $e';
      if (kDebugMode) {
        print(_error);
      }
      rethrow;
    }
  }

  // Bascher l'état de favori d'un produit
  Future<void> toggleFavorite(String productId) async {
    if (_favoriteIds.contains(productId)) {
      await removeFromFavorites(productId);
    } else {
      await addToFavorites(productId);
    }
  }

  // Vérifier si un produit est dans les favoris
  bool isFavorite(String productId) {
    return _favoriteIds.contains(productId);
  }

  // Mettre à jour les produits favoris avec les détails complets
  void updateFavoriteProducts(Map<String, Product> products) {
    _favoriteProducts = Map.from(products)
      ..removeWhere((key, _) => !_favoriteIds.contains(key));
    notifyListeners();
  }

  // Effacer tous les favoris
  Future<void> clearFavorites() async {
    try {
      await FavoriteService.clearFavorites();
      _favoriteIds.clear();
      _favoriteProducts.clear();
      notifyListeners();
    } catch (e) {
      _error = 'Erreur lors de la suppression des favoris: $e';
      rethrow;
    }
  }
}