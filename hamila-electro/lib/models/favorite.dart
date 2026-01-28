import 'package:cloud_firestore/cloud_firestore.dart';

class Favorite {
  final String id;
  final String productId;
  final String userId;
  final DateTime createdAt;

  Favorite({
    required this.id,
    required this.productId,
    required this.userId,
    required this.createdAt,
  });

  factory Favorite.fromMap(Map<String, dynamic> data, String documentId) {
    return Favorite(
      id: documentId,
      productId: data['productId'] as String? ?? '',
      userId: data['userId'] as String? ?? '',
      createdAt: (data['createdAt'] as Timestamp?)?.toDate() ?? DateTime.now(),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'productId': productId,
      'userId': userId,
      'createdAt': Timestamp.fromDate(createdAt),
    };
  }
}
