import 'package:cloud_firestore/cloud_firestore.dart';
import '../../models/category.dart';

class CategoryService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final String _collectionName = 'categories';

  // Stream catégories
  Stream<List<Category>> getCategories() {
    return _firestore
        .collection(_collectionName)
        .orderBy('createdAt')
        .snapshots()
        .map((snapshot) {
      return snapshot.docs
          .map((doc) => Category.fromMap(doc.data(), doc.id))
          .toList();
    });
  }

  // Ajouter catégorie
  Future<void> addCategory(Category category) async {
    await _firestore
        .collection(_collectionName)
        .doc(category.id)
        .set(category.toMap());
  }

  // Modifier
  Future<void> updateCategory(Category category) async {
    await _firestore.collection(_collectionName).doc(category.id).update({
      'name': category.name,
      'imageUrl': category.image,
    });
  }

  // Supprimer
  Future<void> deleteCategory(String id) async {
    await _firestore.collection(_collectionName).doc(id).delete();
  }
}
