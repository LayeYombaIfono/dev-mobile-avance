class Validators {
  // Vérifier numéro téléphone Guinée 🇬🇳
  static String? validatePhone(String phone) {
    if (phone.isEmpty) {
      return "Veuillez entrer un numéro de téléphone";
    }

    if (!phone.startsWith("+224")) {
      return "Utilisez le format international +224XXXXXXXX";
    }

    if (phone.length < 12) {
      return "Numéro de téléphone invalide";
    }

    return null; // OK
  }

  // Vérifier mot de passe
  static String? validatePassword(String password) {
    if (password.isEmpty) {
      return "Veuillez entrer un mot de passe";
    }

    if (password.length < 6) {
      return "Mot de passe trop court (minimum 6 caractères)";
    }

    return null;
  }

  // Vérifier nom
  static String? validateName(String name) {
    if (name.isEmpty) {
      return "Veuillez entrer votre nom";
    }
    return null;
  }
}
