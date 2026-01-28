import 'package:flutter/foundation.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/product.dart';

class ProductProvider with ChangeNotifier {
  final Map<String, List<Product>> _productsByCategory = {};
  final List<Product> _popularProducts = [];
  bool _isLoading = false;
  String? _error;

  Map<String, List<Product>> get productsByCategory => _productsByCategory;
  List<Product> get popularProducts => _popularProducts;
  bool get isLoading => _isLoading;
  String? get error => _error;

  // Charger tous les produits groupés par catégorie
  Future<void> loadProducts() async {
    try {
      _isLoading = true;
      _error = null;
      notifyListeners();

      // Récupérer tous les produits actifs (sans filtre isActive pour l'instant)
      final snapshot = await FirebaseFirestore.instance
          .collection('products')
          .get();

      _productsByCategory.clear();
      _popularProducts.clear();
      
      for (var doc in snapshot.docs) {
        try {
          final product = Product.fromMap(doc.data(), doc.id);
          
          // Ajouter au groupe par catégorie
          _productsByCategory.update(
            product.categoryId,
            (list) => [...list, product],
            ifAbsent: () => [product],
          );
          
          // Pour l'instant, on ne filtre pas les produits populaires
          // car le champ isPopular n'existe plus dans le modèle
          // Vous pouvez ajouter une logique de tri par date ou par ventes plus tard
          _popularProducts.add(product);
        } catch (e) {
          if (kDebugMode) {
            print('Erreur lors du chargement du produit ${doc.id}: $e');
          }
        }
      }
      
      // Trier les produits populaires par date de création (les plus récents d'abord)
      _popularProducts.sort((a, b) => b.createdAt.compareTo(a.createdAt));
      
    } catch (e) {
      _error = 'Erreur lors du chargement des produits: $e';
      if (kDebugMode) {
        print(_error);
      }
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // Obtenir les produits d'une catégorie spécifique
  List<Product> getProductsByCategory(String category) {
    return _productsByCategory[category] ?? [];
  }

  // Rechercher des produits
  List<Product> searchProducts(String query) {
    if (query.isEmpty) return [];
    
    final searchQuery = query.toLowerCase();
    final allProducts = _productsByCategory.values.expand((x) => x).toList();
    
    return allProducts.where((product) {
      return product.name.toLowerCase().contains(searchQuery) ||
          (product.description?.toLowerCase().contains(searchQuery) ?? false);
    }).toList();
  }

  // Récupérer un produit par son ID
  Product? getProductById(String id) {
    try {
      // Parcourir toutes les catégories pour trouver le produit
      for (var categoryProducts in _productsByCategory.values) {
        final product = categoryProducts.firstWhere(
          (p) => p.id == id,
          orElse: () => Product(
            id: '',
            name: '',
            description: '',
            price: 0,
            imageUrl: '',
            categoryId: '',
            stock: 0,
            createdAt: DateTime.now(),
            uuid: '',
          ),
        );
        
        if (product.id.isNotEmpty) {
          return product;
        }
      }
      
      return null;
    } catch (e) {
      if (kDebugMode) {
        print('Erreur lors de la récupération du produit: $e');
      }
      return null;
    }
  }

  // Effacer les données
  void clear() {
    _productsByCategory.clear();
    _popularProducts.clear();
    _isLoading = false;
    _error = null;
    notifyListeners();
  }
}
