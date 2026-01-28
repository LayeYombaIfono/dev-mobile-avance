import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:google_sign_in/google_sign_in.dart';
import '../models/app_user.dart';

class AuthProvider with ChangeNotifier {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  AppUser? _currentUser;
  bool _isLoading = false;

  // Getters
  bool get isLoading => _isLoading;
  AppUser? get currentUser => _currentUser;
  bool get isAuthenticated => _currentUser != null;

  // Écouter les changements d'authentification
  AuthProvider() {
    _auth.authStateChanges().listen(_onAuthStateChanged);
  }

  // Gérer le changement d'état d'authentification
  Future<void> _onAuthStateChanged(User? firebaseUser) async {
    if (firebaseUser == null) {
      _currentUser = null;
      notifyListeners();
      return;
    }

    // Récupérer les données utilisateur depuis Firestore
    try {
      final userDoc = await _firestore.collection('users').doc(firebaseUser.uid).get();
      
      if (userDoc.exists) {
        _currentUser = AppUser.fromMap({
          'uid': firebaseUser.uid,
          'email': firebaseUser.email,
          'phone': firebaseUser.phoneNumber ?? '',
          ...userDoc.data()!,
        });
      } else {
        // Créer un nouvel utilisateur s'il n'existe pas encore
        _currentUser = AppUser(
          uid: firebaseUser.uid,
          fullName: firebaseUser.displayName ?? '',
          email: firebaseUser.email ?? '',
          phone: firebaseUser.phoneNumber ?? '',
          createdAt: DateTime.now(),
        );
        
        // Enregistrer l'utilisateur dans Firestore
        await _firestore
            .collection('users')
            .doc(firebaseUser.uid)
            .set(_currentUser!.toMap());
      }
    } catch (e) {
      debugPrint('Erreur lors de la récupération du profil: $e');
      _currentUser = null;
    }
    
    notifyListeners();
  }

  // Mettre à jour le profil utilisateur
  Future<void> updateUserProfile(AppUser updatedUser) async {
    if (_currentUser == null) return;

    _isLoading = true;
    notifyListeners();

    try {
      // Mettre à jour dans Firestore
      await _firestore
          .collection('users')
          .doc(_currentUser!.uid)
          .update(updatedUser.toMap());

      // Mettre à jour l'utilisateur local
      _currentUser = updatedUser;
      
      // Mettre à jour le profil Firebase Auth si l'email a changé
      if (updatedUser.email != null && 
          updatedUser.email!.isNotEmpty &&
          updatedUser.email != _auth.currentUser?.email) {
        await _auth.currentUser?.updateEmail(updatedUser.email!);
      }
      
      // Mettre à jour le nom d'affichage
      if (updatedUser.fullName.isNotEmpty) {
        await _auth.currentUser?.updateDisplayName(updatedUser.fullName);
      }
      
      notifyListeners();
    } catch (e) {
      debugPrint('Erreur lors de la mise à jour du profil: $e');
      rethrow;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // Se connecter avec email/mot de passe
  Future<UserCredential> signInWithEmailAndPassword(
      String email, String password) async {
    try {
      _isLoading = true;
      notifyListeners();
      
      final userCredential = await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      
      return userCredential;
    } catch (e) {
      debugPrint('Erreur de connexion: $e');
      rethrow;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // S'inscrire avec email/mot de passe
  Future<UserCredential> registerWithEmailAndPassword(
      String email, String password, String fullName, String phone) async {
    try {
      _isLoading = true;
      notifyListeners();
      
      // Créer l'utilisateur dans Firebase Auth
      final userCredential = await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
      
      // Mettre à jour le nom d'affichage
      await userCredential.user?.updateDisplayName(fullName);
      
      // Créer le document utilisateur dans Firestore
      final newUser = AppUser(
        uid: userCredential.user!.uid,
        fullName: fullName,
        email: email,
        phone: phone,
        createdAt: DateTime.now(),
      );
      
      await _firestore
          .collection('users')
          .doc(userCredential.user!.uid)
          .set(newUser.toMap());
      
      return userCredential;
    } catch (e) {
      debugPrint('Erreur d\'inscription: $e');
      rethrow;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // Se connecter avec Google
  Future<UserCredential> signInWithGoogle() async {
    try {
      _isLoading = true;
      notifyListeners();
      
      // Démarrer le flux de connexion Google
      final GoogleSignInAccount? googleUser = await GoogleSignIn().signIn();
      if (googleUser == null) {
        throw FirebaseAuthException(
          code: 'ERROR_ABORTED_BY_USER',
          message: 'La connexion a été annulée',
        );
      }
      
      // Obtenir les détails de la demande d'autorisation
      final GoogleSignInAuthentication googleAuth = 
          await googleUser.authentication;
      
      // Créer un identifiant d'authentification
      final credential = GoogleAuthProvider.credential(
        accessToken: googleAuth.accessToken,
        idToken: googleAuth.idToken,
      );
      
      // Une fois connecté avec Google, connectez-vous à Firebase
      return await _auth.signInWithCredential(credential);
    } catch (e) {
      debugPrint('Erreur de connexion avec Google: $e');
      rethrow;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // Se déconnecter
  Future<void> signOut() async {
    try {
      _isLoading = true;
      notifyListeners();
      
      await _auth.signOut();
      await GoogleSignIn().signOut();
      
      _currentUser = null;
    } catch (e) {
      debugPrint('Erreur lors de la déconnexion: $e');
      rethrow;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // Réinitialiser le mot de passe
  Future<void> resetPassword(String email) async {
    try {
      _isLoading = true;
      notifyListeners();
      
      await _auth.sendPasswordResetEmail(email: email);
    } catch (e) {
      debugPrint('Erreur lors de la réinitialisation du mot de passe: $e');
      rethrow;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}
