import 'package:firebase_auth/firebase_auth.dart';

class AuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;

  // Envoyer code OTP
  Future<void> sendOTP({
    required String phoneNumber,
    required Function(String verificationId) onCodeSent,
    required Function(String error) onError,
  }) async {
    try {
      await _auth.verifyPhoneNumber(
        phoneNumber: phoneNumber,
        verificationCompleted: (PhoneAuthCredential credential) async {
          await _auth.signInWithCredential(credential);
        },
        verificationFailed: (FirebaseAuthException e) {
          String message = "Erreur inconnue";

          if (e.code == 'invalid-phone-number') {
            message = "Numéro de téléphone invalide. Utilisez le format +224XXXXXXXX";
          } else if (e.code == 'too-many-requests') {
            message = "Trop de tentatives. Réessayez plus tard";
          }

          onError(message);
        },
        codeSent: (String verificationId, int? resendToken) {
          onCodeSent(verificationId);
        },
        codeAutoRetrievalTimeout: (String verificationId) {},
      );
    } catch (e) {
      onError("Impossible d’envoyer le code. Vérifiez votre numéro");
    }
  }


  // Vérifier code OTP
  Future<User?> verifyOTP({
    required String verificationId,
    required String smsCode,
  }) async {
    try {
      final credential = PhoneAuthProvider.credential(
        verificationId: verificationId,
        smsCode: smsCode,
      );

      final result = await _auth.signInWithCredential(credential);
      return result.user;
    } on FirebaseAuthException catch (e) {
      if (e.code == 'invalid-verification-code') {
        throw "Code incorrect. Vérifiez le code reçu par SMS";
      } else if (e.code == 'session-expired') {
        throw "Session expirée. Redemandez un nouveau code";
      } else {
        throw "Erreur de vérification. Réessayez";
      }
    }
  }


  User? get currentUser => _auth.currentUser;

  Future<void> logout() async {
    await _auth.signOut();
  }
}
