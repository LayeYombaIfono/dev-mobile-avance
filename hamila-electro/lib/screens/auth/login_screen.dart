import 'package:flutter/material.dart';
import '../../core/constants/colors.dart';
import '../../core/constants/text_styles.dart';
import '../../core/utils/helpers.dart';
import '../../widgets/custom_button.dart';
import '../../widgets/custom_text_field.dart';
import '../../services/firebase/auth_service.dart';
import '../../core/routes/app_routes.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController phoneController = TextEditingController();
  bool isLoading = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.thirdly,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 60),

              const Text("Connexion", style: AppTextStyles.h1),
              const SizedBox(height: 8),
              const Text(
                "Entrez votre numéro de téléphone pour continuer",
                style: AppTextStyles.body,
              ),

              const SizedBox(height: 40),

              // 📱 Téléphone uniquement
              CustomTextField(
                label: "Téléphone",
                hint: "+224 62...",
                controller: phoneController,
                keyboardType: TextInputType.phone,
                prefixIcon: const Icon(Icons.phone_outlined),
              ),

              const SizedBox(height: 40),

              // Bouton continuer
              CustomButton(
                text: "Continuer",
                isLoading: isLoading,
                onPressed: _sendOTP,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _sendOTP() async {
    final phone = phoneController.text.trim();

    if (phone.isEmpty || phone.length < 8) {
      AppSnackBars.showError(context, "Veuillez entrer un numéro valide");
      return;
    }

    setState(() => isLoading = true);

    try {
      final authService = AuthService();

      await authService.sendOTP(
        phoneNumber: phone,
        onCodeSent: (verificationId) {
          Navigator.pushNamed(
            context,
            AppRoutes.otp,
            arguments: {
              'phone': phone,
              'verificationId': verificationId,
            },
          );
        },
        onError: (error) {
          AppSnackBars.showError(context, error);
        },
      );
    } catch (e) {
      AppSnackBars.showError(context, "Erreur lors de l'envoi du code");
    } finally {
      setState(() => isLoading = false);
    }
  }
}
