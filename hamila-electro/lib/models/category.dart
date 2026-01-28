import 'package:cloud_firestore/cloud_firestore.dart';

class Category {
  final String id;
  final String name;
  final String image;

  Category({required this.id, required this.name, required this.image});

  factory Category.fromMap(Map<String, dynamic> data, String documentId) {
    return Category(
      id: data['uuid'] ?? documentId,
      name: data['name'] ?? '',
      image: data['imageUrl'] ?? '',
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'uuid': id,
      'name': name,
      'imageUrl': image,
      'createdAt': FieldValue.serverTimestamp(),
    };
  }
}
