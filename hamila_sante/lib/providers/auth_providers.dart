import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:firebase_auth/firebase_auth.dart' as fb;

import '../repositories/auth_repository.dart';
import '../models/user_model.dart';

// FirebaseAuth user stream
final firebaseUserProvider = StreamProvider<fb.User?>((ref) {
  return fb.FirebaseAuth.instance.authStateChanges();
});

// Firestore UserModel stream for current user
final currentUserModelProvider = StreamProvider<UserModel?>((ref) {
  final auth = ref.watch(firebaseUserProvider).value;
  if (auth == null) return const Stream.empty();
  return AuthRepository.instance.watchUser(auth.uid);
});
