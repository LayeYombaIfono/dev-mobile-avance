import 'package:flutter/foundation.dart';
import 'package:cloud_firestore/cloud_firestore.dart' hide Order;
import 'package:firebase_auth/firebase_auth.dart';
import '../models/order.dart';
import '../models/cart_item.dart';

class OrderProvider with ChangeNotifier {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;
  
  List<Order> _orders = [];
  bool _isLoading = false;
  String? _error;

  List<Order> get orders => [..._orders];
  bool get isLoading => _isLoading;
  String? get error => _error;

  // Créer une nouvelle commande
  Future<void> createOrder({
    required List<CartItem> items,
    required double totalAmount,
    required String city,
    required String district,
  }) async {
    try {
      _isLoading = true;
      _error = null;
      notifyListeners();

      final user = _auth.currentUser;
      if (user == null) {
        throw 'Utilisateur non connecté';
      }

      final orderRef = _firestore.collection('orders').doc();
      final order = Order(
        id: orderRef.id,
        userId: user.uid,
        items: items,
        totalAmount: totalAmount,
        city: city,
        district: district,
        status: 'En attente',
        createdAt: DateTime.now(),
      );

      await orderRef.set({
        'id': order.id,
        'userId': order.userId,
        'items': items.map((item) => {
          'productId': item.productId,
          'name': item.name,
          'price': item.price,
          'quantity': item.quantity,
          'imageUrl': item.imageUrl,
        }).toList(),
        'totalAmount': order.totalAmount,
        'city': order.city,
        'district': order.district,
        'status': order.status,
        'createdAt': Timestamp.fromDate(order.createdAt),
      });

      _orders.add(order);
      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _error = 'Erreur lors de la création de la commande: $e';
      _isLoading = false;
      notifyListeners();
      rethrow;
    }
  }

  // Récupérer les commandes de l'utilisateur
  Future<void> fetchUserOrders() async {
    try {
      _isLoading = true;
      _error = null;
      notifyListeners();

      final user = _auth.currentUser;
      if (user == null) {
        throw 'Utilisateur non connecté';
      }

      final snapshot = await _firestore
          .collection('orders')
          .where('userId', isEqualTo: user.uid)
          .orderBy('createdAt', descending: true)
          .get();

      _orders = snapshot.docs.map((doc) {
        final data = doc.data();
        return Order(
          id: doc.id,
          userId: data['userId'] ?? '',
          items: (data['items'] as List?)?.map((item) => CartItem(
                productId: item['productId'] ?? '',
                name: item['name'] ?? '',
                price: (item['price'] as num?)?.toDouble() ?? 0.0,
                quantity: (item['quantity'] as int?) ?? 1,
                imageUrl: item['imageUrl'] ?? '', id: '',
              )).toList() ?? [],
          totalAmount: (data['totalAmount'] as num?)?.toDouble() ?? 0.0,
          city: data['city'] ?? '',
          district: data['district'] ?? '',
          status: data['status'] ?? 'pending',
          createdAt: (data['createdAt'] as Timestamp?)?.toDate() ?? DateTime.now(),
        );
      }).toList();

      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _error = 'Erreur lors du chargement des commandes: $e';
      _isLoading = false;
      notifyListeners();
      rethrow;
    }
  }

  // Mettre à jour le statut d'une commande
  Future<void> updateOrderStatus(String orderId, String newStatus) async {
    try {
      _isLoading = true;
      _error = null;
      notifyListeners();

      await _firestore.collection('orders').doc(orderId).update({
        'status': newStatus,
      });

      final orderIndex = _orders.indexWhere((order) => order.id == orderId);
      if (orderIndex >= 0) {
        final updatedOrder = Order(
          id: _orders[orderIndex].id,
          userId: _orders[orderIndex].userId,
          items: _orders[orderIndex].items,
          totalAmount: _orders[orderIndex].totalAmount,
          city: _orders[orderIndex].city,
          district: _orders[orderIndex].district,
          status: newStatus,
          createdAt: _orders[orderIndex].createdAt,
        );
        _orders[orderIndex] = updatedOrder;
      }

      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _error = 'Erreur lors de la mise à jour de la commande: $e';
      _isLoading = false;
      notifyListeners();
      rethrow;
    }
  }

  // Annuler une commande
  Future<void> cancelOrder(String orderId) async {
    try {
      await updateOrderStatus(orderId, 'Annulée');
    } catch (e) {
      _error = 'Erreur lors de l\'annulation de la commande: $e';
      notifyListeners();
      rethrow;
    }
  }

  // Effacer les erreurs
  void clearError() {
    _error = null;
    notifyListeners();
  }
}
