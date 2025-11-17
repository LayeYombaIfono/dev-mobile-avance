import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../core/theme/app_colors.dart';
import '../../services/auth_service.dart';
import '../../models/user_model.dart';
import '../../repositories/auth_repository.dart';

class SignupPage extends StatefulWidget {
  const SignupPage({super.key});

  @override
  State<SignupPage> createState() => _SignupPageState();
}

class _SignupPageState extends State<SignupPage> {
  final _formKey = GlobalKey<FormState>();

  final _nameCtrl = TextEditingController();
  final _contactCtrl = TextEditingController(); // phone or email
  final _cityCtrl = TextEditingController();
  final _passwordCtrl = TextEditingController();
  final _confirmPasswordCtrl = TextEditingController();

  bool _obscurePwd = true;
  bool _obscureConfirm = true;
  bool _loading = false;

  @override
  void dispose() {
    _nameCtrl.dispose();
    _contactCtrl.dispose();
    _cityCtrl.dispose();
    _passwordCtrl.dispose();
    _confirmPasswordCtrl.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    FocusScope.of(context).unfocus();
    if (!(_formKey.currentState?.validate() ?? false)) return;

    final email = _contactCtrl.text.trim();
    final pwd = _passwordCtrl.text.trim();

    // Validation simple email pour MVP
    if (!email.contains('@')) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Veuillez entrer un e-mail valide')),
      );
      return;
    }

    setState(() => _loading = true);
    try {
      final cred = await AuthService.instance.signUpWithEmail(email: email, password: pwd);
      final uid = cred.user?.uid;
      if (uid != null) {
        final now = DateTime.now();
        final user = UserModel(
          uid: uid,
          fullName: _nameCtrl.text.trim(),
          contact: email,
          city: _cityCtrl.text.trim(),
          createdAt: now,
          updatedAt: now,
        );
        await AuthRepository.instance.saveUser(user);
      }
      if (mounted) {
        context.go('/home');
      }
    } on Exception catch (e) {
      final msg = e.toString().replaceFirst('Exception: ', '');
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(msg.isEmpty ? 'Erreur lors de la création' : msg)),
        );
      }
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Inscription'),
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
                const SizedBox(height: 8),
                // Nom complet
                Text('Nom complet', style: theme.textTheme.bodyMedium),
                const SizedBox(height: 6),
                TextFormField(
                  controller: _nameCtrl,
                  decoration: const InputDecoration(
                    hintText: 'Entrer votre nom complet',
                  ),
                  enabled: !_loading,
                  validator: (v) => (v == null || v.trim().isEmpty)
                      ? 'Champ obligatoire'
                      : null,
                ),
                const SizedBox(height: 16),
                // Téléphone/e-mail
                Text('Téléphone/e-mail', style: theme.textTheme.bodyMedium),
                const SizedBox(height: 6),
                TextFormField(
                  controller: _contactCtrl,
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
                // Ville/Quartier
                Text('Ville/Quartier', style: theme.textTheme.bodyMedium),
                const SizedBox(height: 6),
                TextFormField(
                  controller: _cityCtrl,
                  decoration: const InputDecoration(
                    hintText: 'Entrer votre ville/Quartier',
                  ),
                  enabled: !_loading,
                  validator: (v) => (v == null || v.trim().isEmpty)
                      ? 'Champ obligatoire'
                      : null,
                ),
                const SizedBox(height: 16),
                // Mot de passe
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
                  validator: (v) => (v == null || v.length < 6)
                      ? 'Au moins 6 caractères'
                      : null,
                ),
                const SizedBox(height: 16),
                // Confirmation mot de passe
                Text('Confirmation mot de passe', style: theme.textTheme.bodyMedium),
                const SizedBox(height: 6),
                TextFormField(
                  controller: _confirmPasswordCtrl,
                  obscureText: _obscureConfirm,
                  decoration: InputDecoration(
                    hintText: 'Entrer le mot de passe',
                    suffixIcon: IconButton(
                      onPressed: () => setState(() => _obscureConfirm = !_obscureConfirm),
                      icon: Icon(_obscureConfirm
                          ? Icons.visibility_off_rounded
                          : Icons.visibility_rounded),
                    ),
                  ),
                  enabled: !_loading,
                  validator: (v) => (v != _passwordCtrl.text)
                      ? 'Les mots de passe ne correspondent pas'
                      : null,
                ),
                const SizedBox(height: 24),
                // Bouton créer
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
                        : const Text('Créer mon compte'),
                  ),
                ),
                const SizedBox(height: 16),
                // Déjà un compte
                Center(
                  child: Column(
                    children: [
                      Text(
                        'Avez-vous déjà un compte ?',
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: Colors.black54,
                        ),
                      ),
                      const SizedBox(height: 6),
                      GestureDetector(
                        onTap: () => context.go('/login'),
                        child: const Row(
                          mainAxisSize: MainAxisSize.min,
                          children:  [
                            Icon(Icons.arrow_right_alt_rounded,
                                size: 18, color: Color(0xFFF6A7C1)),
                            SizedBox(width: 4),
                            Text(
                              'Se connecter',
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
                const SizedBox(height: 16),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
