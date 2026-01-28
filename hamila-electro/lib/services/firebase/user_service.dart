import 'package:cloud_firestore/cloud_firestore.dart';

import '../../models/app_user.dart';

class UserService {
  final CollectionReference usersCollection = FirebaseFirestore.instance
      .collection('users');

  // Créer un utilisateur dans Firestore
  Future<void> createUser(AppUser user) async {
    await usersCollection.doc(user.uid).set(user.toMap());
  }

  // Vérifier si un utilisateur existe déjà
  Future<bool> userExists(String uid) async {
    final doc = await usersCollection.doc(uid).get();
    return doc.exists;
  }

  // Récupérer un utilisateur
  Future<AppUser?> getUser(String uid) async {
    final doc = await usersCollection.doc(uid).get();
    if (!doc.exists) return null;
    return AppUser.fromMap(doc.data() as Map<String, dynamic>);
  }

  // Mettre à jour un utilisateur
  Future<void> updateUser(AppUser user) async {
    await usersCollection.doc(user.uid).update(user.toMap());
  }
}
