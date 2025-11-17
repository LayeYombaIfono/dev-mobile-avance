import 'package:cloud_firestore/cloud_firestore.dart';

import '../models/user_model.dart';

class AuthRepository {
  AuthRepository._();
  static final AuthRepository instance = AuthRepository._();

  final _db = FirebaseFirestore.instance;

  CollectionReference<Map<String, dynamic>> get _usersCol => _db.collection('users');

  Future<void> saveUser(UserModel user) async {
    final ref = _usersCol.doc(user.uid);
    final snap = await ref.get();
    final data = user.toMap();

    if (snap.exists) {
      // Preserve createdAt; update updatedAt via server timestamp
      data.remove('createdAt');
      await ref.set({
        ...data,
        'updatedAt': FieldValue.serverTimestamp(),
      }, SetOptions(merge: true));
    } else {
      // New document: set both timestamps from server
      await ref.set({
        ...data,
        'createdAt': FieldValue.serverTimestamp(),
        'updatedAt': FieldValue.serverTimestamp(),
      }, SetOptions(merge: true));
    }
  }

  Future<UserModel?> getUserById(String uid) async {
    final snap = await _usersCol.doc(uid).get();
    if (!snap.exists) return null;
    return UserModel.fromMap(snap.data()!);
  }

  Future<bool> userExists(String uid) async {
    final snap = await _usersCol.doc(uid).get();
    return snap.exists;
  }

  Stream<UserModel?> watchUser(String uid) {
    return _usersCol.doc(uid).snapshots().map((snap) {
      if (!snap.exists || snap.data() == null) return null;
      return UserModel.fromMap(snap.data()!);
    });
  }
}

