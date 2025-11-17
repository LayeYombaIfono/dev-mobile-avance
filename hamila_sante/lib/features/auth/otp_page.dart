import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../core/theme/app_colors.dart';
import '../../services/auth_service.dart';
import '../../repositories/auth_repository.dart';
import '../../models/user_model.dart';

class OtpPage extends StatefulWidget {
  const OtpPage({super.key, required this.verificationId, required this.phone, this.resendToken});

  final String verificationId;
  final String phone;
  final int? resendToken;

  @override
  State<OtpPage> createState() => _OtpPageState();
}

class _OtpPageState extends State<OtpPage> {
  final _codeCtrl = TextEditingController();
  bool _loading = false;
  bool _resending = false;
  late String _verificationId; // keep latest verificationId
  int? _resendToken;

  @override
  void dispose() {
    _codeCtrl.dispose();
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    _verificationId = widget.verificationId;
    _resendToken = widget.resendToken;
  }

  Future<void> _verify() async {
    final code = _codeCtrl.text.trim();
    if (code.length < 6) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Code invalide')),
      );
      return;
    }
    setState(() => _loading = true);
    try {
      await AuthService.instance.signInWithSmsCode(
        verificationId: _verificationId,
        smsCode: code,
      );
      // Ensure user document exists
      final user = AuthService.instance
          .authStateChanges()
          .firstWhere((u) => u != null);
      final u = await user;
      if (u != null) {
        final exists = await AuthRepository.instance.userExists(u.uid);
        if (!exists) {
          final now = DateTime.now();
          await AuthRepository.instance.saveUser(UserModel(
            uid: u.uid,
            fullName: '',
            contact: widget.phone,
            city: '',
            createdAt: now,
            updatedAt: now,
          ));
        }
      }
      if (mounted) context.go('/home');
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(e.toString().replaceFirst('Exception: ', ''))),
      );
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  Future<void> _resend() async {
    setState(() => _resending = true);
    try {
      await AuthService.instance.verifyPhoneNumber(
        phoneNumber: widget.phone,
        forceResendingToken: _resendToken,
        verificationCompleted: (cred) async {
          try {
            await AuthService.instance.signInWithPhoneCredential(cred);
            // Ensure user document exists on auto-retrieval
            final user = AuthService.instance
                .authStateChanges()
                .firstWhere((u) => u != null);
            final u = await user;
            if (u != null) {
              final exists = await AuthRepository.instance.userExists(u.uid);
              if (!exists) {
                final now = DateTime.now();
                await AuthRepository.instance.saveUser(UserModel(
                  uid: u.uid,
                  fullName: '',
                  contact: widget.phone,
                  city: '',
                  createdAt: now,
                  updatedAt: now,
                ));
              }
            }
            if (mounted) context.go('/home');
          } catch (_) {}
        },
        verificationFailed: (e) {
          if (!mounted) return;
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(e.message ?? 'Échec de l\'envoi')),
          );
        },
        codeSent: (verificationId, resendToken) {
          if (!mounted) return;
          setState(() {
            _verificationId = verificationId;
            _resendToken = resendToken;
          });
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Code renvoyé')),
          );
        },
        codeAutoRetrievalTimeout: (_) {},
      );
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(e.toString().replaceFirst('Exception: ', ''))),
      );
    } finally {
      if (mounted) setState(() => _resending = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Vérification'),
        backgroundColor: Colors.white,
        foregroundColor: AppColors.textPrimary,
        elevation: 0,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text('Code envoyé à ${widget.phone}', style: theme.textTheme.bodyMedium),
              const SizedBox(height: 8),
              TextField(
                controller: _codeCtrl,
                keyboardType: TextInputType.number,
                maxLength: 6,
                decoration: const InputDecoration(
                  hintText: 'Entrez le code à 6 chiffres',
                  counterText: '',
                ),
                enabled: !_loading,
              ),
              const SizedBox(height: 16),
              SizedBox(
                height: 50,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    foregroundColor: Colors.white,
                  ),
                  onPressed: _loading ? null : _verify,
                  child: _loading
                      ? const SizedBox(
                          height: 22,
                          width: 22,
                          child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white),
                        )
                      : const Text('Vérifier'),
                ),
              ),
              const SizedBox(height: 12),
              TextButton(
                onPressed: _resending ? null : _resend,
                child: _resending
                    ? const SizedBox(
                        height: 18,
                        width: 18,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : const Text('Renvoyer le code'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
