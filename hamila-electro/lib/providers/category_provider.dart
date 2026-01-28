import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/category.dart';

class CategoryProvider with ChangeNotifier {
  void _safeNotifyListeners() {
    // Schedule the notification for the next frame to avoid setState() during build
    WidgetsBinding.instance.addPostFrameCallback((_) {
      notifyListeners();
    });
  }
  
  final List<Category> _categories = [];
  bool _isLoading = false;

  List<Category> get categories => _categories;
  bool get isLoading => _isLoading;
  String? _error;
  String? get error => _error;



  Future<void> loadCategories() async {
    if (_isLoading) return;
    
    try {
      debugPrint('Début du chargement des catégories...');
      _isLoading = true;
      _error = null;
      _safeNotifyListeners();

      final snapshot = await FirebaseFirestore.instance
          .collection('categories')
          .orderBy('createdAt')
          .get();

      debugPrint('${snapshot.docs.length} catégories récupérées depuis Firestore');
      
      _categories.clear();

      final categories = snapshot.docs.map(
        (doc) {
          debugPrint('Catégorie doc data: ${doc.data()}');
          return Category.fromMap(doc.data(), doc.id);
        },
      ).toList();
      
      _categories.addAll(categories);
      debugPrint('${_categories.length} catégories chargées avec succès');
    } catch (e) {
      _error = 'Erreur lors du chargement des catégories: $e';
      debugPrint(_error);
      rethrow;
    } finally {
      _isLoading = false;
      _safeNotifyListeners();
    }
  }
}
