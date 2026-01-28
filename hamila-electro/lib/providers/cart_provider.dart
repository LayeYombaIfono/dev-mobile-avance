// lib/providers/cart_provider.dart
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../models/cart_item.dart';

class CartProvider with ChangeNotifier {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;

  List<CartItem> _items = [];
  bool _isLoading = false;

  List<CartItem> get items => _items;
  bool get isLoading => _isLoading;
  int get itemCount => _items.length;
  double get totalAmount => _items.fold(0, (sum, item) => sum + item.totalPrice);

  // Charger le panier depuis Firestore
  Future<void> loadCart() async {
    final user = _auth.currentUser;
    if (user == null) return;

    try {
      _isLoading = true;
      notifyListeners();

      final snapshot = await _firestore
          .collection('carts')
          .doc(user.uid)
          .collection('items')
          .get();

      _items = snapshot.docs
          .map((doc) => CartItem.fromMap(doc.id, doc.data()))
          .toList();
    } catch (e) {
      debugPrint('Erreur lors du chargement du panier: $e');
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // Ajouter un article au panier
  Future<void> addItem(String productId, String name, double price, String imageUrl) async {
    final user = _auth.currentUser;
    if (user == null) return;

    try {
      _isLoading = true;
      notifyListeners();

      // Vérifier si l'article est déjà dans le panier
      final existingItemIndex = _items.indexWhere((item) => item.productId == productId);

      if (existingItemIndex >= 0) {
        // Mettre à jour la quantité
        final updatedItem = _items[existingItemIndex];
        updatedItem.quantity++;
        await _firestore
            .collection('carts')
            .doc(user.uid)
            .collection('items')
            .doc(updatedItem.id)
            .update({'quantity': updatedItem.quantity});
      } else {
        // Ajouter un nouvel article
        final docRef = await _firestore
            .collection('carts')
            .doc(user.uid)
            .collection('items')
            .add({
          'productId': productId,
          'name': name,
          'price': price,
          'imageUrl': imageUrl,
          'quantity': 1,
        });

        _items.add(CartItem(
          id: docRef.id,
          productId: productId,
          name: name,
          price: price,
          imageUrl: imageUrl,
          quantity: 1,
        ));
      }

      await loadCart(); // Recharger le panier
    } catch (e) {
      debugPrint('Erreur lors de l\'ajout au panier: $e');
      rethrow;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // Supprimer un article du panier
  Future<void> removeItem(String itemId) async {
    final user = _auth.currentUser;
    if (user == null) return;

    try {
      _isLoading = true;
      notifyListeners();

      await _firestore
          .collection('carts')
          .doc(user.uid)
          .collection('items')
          .doc(itemId)
          .delete();

      _items.removeWhere((item) => item.id == itemId);
    } catch (e) {
      debugPrint('Erreur lors de la suppression du panier: $e');
      rethrow;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // Mettre à jour la quantité d'un article
  Future<void> updateQuantity(String itemId, int newQuantity) async {
    if (newQuantity <= 0) {
      await removeItem(itemId);
      return;
    }

    final user = _auth.currentUser;
    if (user == null) return;

    try {
      _isLoading = true;
      notifyListeners();

      await _firestore
          .collection('carts')
          .doc(user.uid)
          .collection('items')
          .doc(itemId)
          .update({'quantity': newQuantity});

      final itemIndex = _items.indexWhere((item) => item.id == itemId);
      if (itemIndex >= 0) {
        _items[itemIndex].quantity = newQuantity;
      }
    } catch (e) {
      debugPrint('Erreur lors de la mise à jour de la quantité: $e');
      rethrow;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // Vider le panier
  Future<void> clearCart() async {
    final user = _auth.currentUser;
    if (user == null) return;

    try {
      _isLoading = true;
      notifyListeners();

      final batch = _firestore.batch();
      final itemsRef = _firestore
          .collection('carts')
          .doc(user.uid)
          .collection('items');

      for (var item in _items) {
        batch.delete(itemsRef.doc(item.id));
      }

      await batch.commit();
      _items.clear();
    } catch (e) {
      debugPrint('Erreur lors de la suppression du panier: $e');
      rethrow;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}