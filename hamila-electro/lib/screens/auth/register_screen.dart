import 'package:flutter/material.dart';
import '../../core/constants/colors.dart';
import '../../core/constants/text_styles.dart';
import '../../core/utils/helpers.dart';
import '../../widgets/custom_button.dart';
import '../../widgets/custom_text_field.dart';
import '../../services/firebase/user_service.dart';
import '../../models/app_user.dart';
import '../../core/routes/app_routes.dart';

class RegisterScreen extends StatefulWidget {
  final String uid;
  final String phone;

  const RegisterScreen({super.key, required this.uid, required this.phone});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  late TextEditingController phoneController;

  bool isLoading = false;

  @override
  void initState() {
    super.initState();
    phoneController = TextEditingController(text: widget.phone);
  }

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    phoneController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.thirdly,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 20),
                const Text("Créer un compte", style: AppTextStyles.h1),
                const SizedBox(height: 8),
                const Text(
                  "Finalisez votre inscription",
                  style: AppTextStyles.body,
                ),
                const SizedBox(height: 30),

                // Nom complet
                CustomTextField(
                  label: "Nom complet",
                  hint: "Entrez votre nom",
                  controller: nameController,
                  prefixIcon: const Icon(Icons.person_outline),
                ),
                const SizedBox(height: 20),

                // Téléphone (non modifiable)
                CustomTextField(
                  label: "Téléphone",
                  hint: widget.phone,
                  enabled: false,
                  controller: phoneController,
                  prefixIcon: const Icon(Icons.phone_outlined),
                ),
                const SizedBox(height: 20),

                // Email
                CustomTextField(
                  label: "Email (optionnel)",
                  hint: "Entrez votre email",
                  controller: emailController,
                  keyboardType: TextInputType.emailAddress,
                  prefixIcon: const Icon(Icons.email_outlined),
                ),
                const SizedBox(height: 30),

                // Bouton inscription
                CustomButton(
                  text: "Créer mon compte",
                  isLoading: isLoading,
                  onPressed: () => _register(),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _register() async {
    final fullName = nameController.text.trim();
    final email = emailController.text.trim();

    if (fullName.isEmpty) {
      AppSnackBars.showError(context, "Veuillez entrer votre nom complet");
      return;
    }

    setState(() => isLoading = true);

    try {
      final userService = UserService();

      final newUser = AppUser(
        uid: widget.uid,
        phone: widget.phone,
        fullName: fullName,
        email: email,
        createdAt: DateTime.now(),
      );

      await userService.createUser(newUser);

      AppSnackBars.showSuccess(context, "Compte créé avec succès 🎉");

      Navigator.pushReplacementNamed(context, AppRoutes.home);
    } catch (e) {
      AppSnackBars.showError(context, "Erreur lors de la création du compte");
    } finally {
      setState(() => isLoading = false);
    }
  }
}
