import 'package:firebase_auth/firebase_auth.dart' hide AuthProvider;
import 'package:flutter/material.dart';
import 'package:hamila_electro/core/constants/colors.dart';
import 'package:hamila_electro/models/app_user.dart';
import 'package:hamila_electro/providers/auth_provider.dart';
import 'package:hamila_electro/widgets/custom_text_field.dart';
import 'package:provider/provider.dart';

class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({Key? key}) : super(key: key);

  @override
  _EditProfileScreenState createState() => _EditProfileScreenState();
}

// ... (les imports restent les mêmes)

class _EditProfileScreenState extends State<EditProfileScreen> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _nameController;
  late TextEditingController _emailController;
  late TextEditingController _phoneController;
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    final user = Provider.of<AuthProvider>(context, listen: false).currentUser;
    _nameController = TextEditingController(text: user?.fullName ?? '');
    _emailController = TextEditingController(text: user?.email ?? '');
    _phoneController = TextEditingController(text: user?.phone ?? '');
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  Future<void> _updateProfile() async {
    if (!_formKey.currentState!.validate()) return;
    if (!mounted) return;

    setState(() => _isLoading = true);

    try {
      final authProvider = Provider.of<AuthProvider>(context, listen: false);
      if (authProvider.currentUser == null) {
        throw Exception('Utilisateur non connecté');
      }

      final currentUser = authProvider.currentUser!;
      final updatedUser = AppUser(
        uid: currentUser.uid,
        fullName: _nameController.text.trim(),
        email: _emailController.text.trim(),
        phone: _phoneController.text.trim(),
        createdAt: currentUser.createdAt,
      );

      // Mettre à jour le profil (y compris l'email si nécessaire)
      await authProvider.updateUserProfile(updatedUser);

      // Envoyer un email de vérification si l'email a été modifié
      if (currentUser.email != _emailController.text.trim()) {
        await FirebaseAuth.instance.currentUser?.sendEmailVerification();
      }

      if (!mounted) return;

      Navigator.of(context).pop(updatedUser);

      if (mounted) {
        String message = 'Profil mis à jour avec succès';
        if (currentUser.email != _emailController.text.trim()) {
          message +=
              '\nUn email de vérification a été envoyé à ${_emailController.text}';
        }

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(message),
            behavior: SnackBarBehavior.floating,
            duration: const Duration(seconds: 4),
          ),
        );
      }
    } catch (e) {
      if (!mounted) return;

      String errorMessage = 'Erreur lors de la mise à jour du profil';
      if (e.toString().contains('email-already-in-use')) {
        errorMessage = 'Cet email est déjà utilisé par un autre compte';
      } else if (e.toString().contains('requires-recent-login')) {
        errorMessage =
            'Veuillez vous reconnecter pour mettre à jour votre email';
      } else if (e.toString().contains('invalid-email')) {
        errorMessage = 'Adresse email invalide';
      } else if (e.toString().contains('operation-not-allowed')) {
        errorMessage =
            'Cette opération n\'est pas autorisée. Veuillez vérifier votre configuration Firebase';
      }

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            '$errorMessage: ${e.toString().split(']').last.trim()}',
          ),
          backgroundColor: Colors.red,
          behavior: SnackBarBehavior.floating,
          duration: const Duration(seconds: 4),
        ),
      );
    } finally {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final user = Provider.of<AuthProvider>(context).currentUser;
    if (user == null) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Modifier le profil'),
        backgroundColor: AppColors.primary,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.of(context).pop(),
        ),
        actions: [
          if (_isLoading)
            const Padding(
              padding: EdgeInsets.all(16.0),
              child: CircularProgressIndicator(color: Colors.white),
            )
          else
            TextButton(
              onPressed: _updateProfile,
              child: const Text(
                'Enregistrer',
                style: TextStyle(color: Colors.white),
              ),
            ),
        ],
      ),
      body: Form(
        key: _formKey,
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              // Champs du formulaire
              CustomTextField(
                hint: "Entrer le nom complet",
                controller: _nameController,
                label: 'Nom complet',
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Veuillez entrer votre nom';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              CustomTextField(
                hint: "Email",
                controller: _emailController,
                label: 'Email',
                keyboardType: TextInputType.emailAddress,
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Veuillez entrer votre email';
                  }
                  if (!value.contains('@')) {
                    return 'Veuillez entrer un email valide';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              CustomTextField(
                hint: "+224621.....",
                controller: _phoneController,
                label: 'Téléphone',
                keyboardType: TextInputType.phone,
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Veuillez entrer votre numéro';
                  }
                  return null;
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
