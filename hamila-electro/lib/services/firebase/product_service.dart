import 'package:cloud_firestore/cloud_firestore.dart';
import '../../models/product.dart';

class ProductService {
  final CollectionReference productsCollection =
  FirebaseFirestore.instance.collection('products');

  // Récupérer produits d'une catégorie
  Stream<List<Product>> getProductsByCategory(String categoryId) {
    return productsCollection
        .where('categoryId', isEqualTo: categoryId)
        .where('isActive', isEqualTo: true)
        .snapshots()
        .map((snapshot) {
      return snapshot.docs.map((doc) {
        return Product.fromMap(
          doc.data() as Map<String, dynamic>,
          doc.id,
        );
      }).toList();
    });
  }
}
