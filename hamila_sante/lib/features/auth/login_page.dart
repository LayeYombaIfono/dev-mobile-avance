import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../core/theme/app_colors.dart';
import '../../services/auth_service.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _formKey = GlobalKey<FormState>();
  final _identifierCtrl = TextEditingController(); // phone or email
  final _passwordCtrl = TextEditingController();
  bool _obscurePwd = true;
  bool _loading = false;

  @override
  void dispose() {
    _identifierCtrl.dispose();
    _passwordCtrl.dispose();
    super.dispose();
  }

  bool _isEmail(String value) => value.contains('@');

  Future<void> _submit() async {
    FocusScope.of(context).unfocus();
    if (!(_formKey.currentState?.validate() ?? false)) return;

    final id = _identifierCtrl.text.trim();
    final pwd = _passwordCtrl.text.trim();

    setState(() => _loading = true);
    try {
      if (_isEmail(id)) {
        // Email + mot de passe
        await AuthService.instance.signInWithEmail(email: id, password: pwd);
        if (mounted) context.go('/home');
      } else {
        // Numéro de téléphone -> on démarre un flux OTP (le mot de passe n'est pas utilisé côté Firebase Phone Auth)
        await AuthService.instance.verifyPhoneNumber(
          phoneNumber: id,
          verificationCompleted: (cred) async {
            try {
              await AuthService.instance.signInWithPhoneCredential(cred);
              if (mounted) context.go('/home');
            } catch (_) {}
          },
          verificationFailed: (e) {
            if (!mounted) return;
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(e.message ?? 'Échec de la vérification')),
            );
          },
          codeSent: (verificationId, resendToken) {
            if (!mounted) return;
            context.push('/otp', extra: {
              'verificationId': verificationId,
              'resendToken': resendToken,
              'phone': id,
            });
          },
          codeAutoRetrievalTimeout: (_) {},
        );
      }
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(e.toString().replaceFirst('Exception: ', ''))),
      );
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Se connecter'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.go('/home'),
        ),
        backgroundColor: Colors.white,
        foregroundColor: AppColors.textPrimary,
        elevation: 0,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text('Téléphone/e-mail', style: theme.textTheme.bodyMedium),
                const SizedBox(height: 6),
                TextFormField(
                  controller: _identifierCtrl,
                  decoration: const InputDecoration(
                    hintText: 'Entrer votre numéro de téléphone ou e-mail',
                  ),
                  enabled: !_loading,
                  validator: (v) => (v == null || v.trim().isEmpty)
                      ? 'Champ obligatoire'
                      : null,
                  keyboardType: TextInputType.emailAddress,
                ),
                const SizedBox(height: 16),
                Text('Mot de passe', style: theme.textTheme.bodyMedium),
                const SizedBox(height: 6),
                TextFormField(
                  controller: _passwordCtrl,
                  obscureText: _obscurePwd,
                  decoration: InputDecoration(
                    hintText: 'Entrer le mot de passe',
                    suffixIcon: IconButton(
                      onPressed: () => setState(() => _obscurePwd = !_obscurePwd),
                      icon: Icon(_obscurePwd
                          ? Icons.visibility_off_rounded
                          : Icons.visibility_rounded),
                    ),
                  ),
                  enabled: !_loading,
                  validator: (v) => (_isEmail(_identifierCtrl.text))
                      ? (v == null || v.isEmpty ? 'Champ obligatoire' : null)
                      : null, // si téléphone, on n'impose pas le mot de passe (OTP)
                ),
                const SizedBox(height: 20),
                SizedBox(
                  height: 50,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.button,
                      foregroundColor: Colors.white,
                    ),
                    onPressed: _loading ? null : _submit,
                    child: _loading
                        ? const SizedBox(
                            height: 22,
                            width: 22,
                            child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white),
                          )
                        : const Text('Se connecter'),
                  ),
                ),
                const SizedBox(height: 16),
                Center(
                  child: Column(
                    children: [
                      Text(
                        'Vous n\'avez pas encore de compte ?',
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: Colors.black54,
                          fontStyle: FontStyle.italic,
                        ),
                      ),
                      const SizedBox(height: 6),
                      GestureDetector(
                        onTap: () => context.go('/signup'),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: const [
                            Icon(Icons.arrow_right_alt_rounded, size: 18, color: Color(0xFFF6A7C1)),
                            SizedBox(width: 4),
                            Text(
                              'S\'inscrire',
                              style: TextStyle(
                                color: Color(0xFFF6A7C1),
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
