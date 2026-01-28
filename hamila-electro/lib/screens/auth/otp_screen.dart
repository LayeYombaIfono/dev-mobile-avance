import 'package:flutter/material.dart';
import 'package:hamila_electro/core/routes/app_routes.dart';
import 'package:hamila_electro/core/utils/helpers.dart';

import '../../core/constants/colors.dart';
import '../../core/constants/text_styles.dart';
import '../../services/firebase/auth_service.dart';
import '../../services/firebase/user_service.dart';
import '../../widgets/custom_button.dart';
import '../../widgets/custom_text_field.dart';

class OtpScreen extends StatelessWidget {
  final String phone;
  final String verificationId;

  OtpScreen({super.key, required this.phone, required this.verificationId});

  final TextEditingController otpController = TextEditingController();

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
              const SizedBox(height: 40),

              const Text("Vérification", style: AppTextStyles.h1),
              const SizedBox(height: 8),
              Text(
                "Entrez le code envoyé au $phone",
                style: AppTextStyles.body,
              ),

              const SizedBox(height: 40),

              CustomTextField(
                label: "Code",
                hint: "Entrez le code",
                controller: otpController,
                keyboardType: TextInputType.number,
                prefixIcon: const Icon(Icons.lock_outline),
              ),

              const SizedBox(height: 30),

              CustomButton(
                text: "Valider",
                onPressed: () async {
                  try {
                    if (otpController.text.trim().isEmpty) {
                      AppSnackBars.showError(
                        context,
                        "Veuillez entrer le code OTP",
                      );
                      return;
                    }

                    final authService = AuthService();
                    final userService = UserService();

                    final user = await authService.verifyOTP(
                      verificationId: verificationId,
                      smsCode: otpController.text.trim(),
                    );

                    if (user != null) {
                      final exists = await userService.userExists(user.uid);

                      if (exists) {
                        //  UTILISATEUR EXISTE → LOGIN DIRECT
                        final appUser = await userService.getUser(user.uid);

                        AppSnackBars.showSuccess(
                          context,
                          "Bienvenue ${appUser?.fullName} 👋",
                        );

                        Navigator.pushReplacementNamed(context, AppRoutes.home);
                      } else {
                        //  NOUVEL UTILISATEUR → ALLER INSCRIPTION
                        Navigator.pushReplacementNamed(
                          context,
                          AppRoutes.register,
                          arguments: {'uid': user.uid, 'phone': phone},
                        );
                      }
                    }
                  } catch (e) {
                    AppSnackBars.showError(
                      context,
                      "Code OTP invalide ou expiré",
                    );
                  }
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
