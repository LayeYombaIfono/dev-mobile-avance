import 'package:flutter/material.dart';
import 'package:hamila_electro/core/constants/colors.dart';
import 'package:hamila_electro/core/constants/text_styles.dart';
import 'package:hamila_electro/core/routes/app_routes.dart';
import 'package:hamila_electro/providers/auth_provider.dart';
import 'package:hamila_electro/screens/profile/edit_profile_screen.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({Key? key}) : super(key: key);

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  String _formatPhoneNumber(String phone) {
    if (phone.startsWith('+224')) {
      return '${phone.substring(0, 4)} ${phone.substring(4, 7)} ${phone.substring(7, 10)} ${phone.substring(10)}';
    }
    return phone;
  }

  String _formatDate(DateTime date) {
    return DateFormat('dd/MM/yyyy').format(date);
  }

  @override
  Widget build(BuildContext context) {
    final authProvider = Provider.of<AuthProvider>(context);
    final user = authProvider.currentUser;

    if (user == null) {
      // Si l'utilisateur n'est pas connecté, on le redirige vers l'écran de connexion
      WidgetsBinding.instance.addPostFrameCallback((_) {
        Navigator.pushReplacementNamed(context, AppRoutes.login);
      });
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }
    return Scaffold(
      appBar: AppBar(
        title: const Text('Mon Profil', style: TextStyle(color: Colors.white)),
        centerTitle: true,
        backgroundColor: AppColors.primary,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Section Photo de profil et informations
            Center(
              child: Column(
                children: [
                  Stack(
                    children: [
                      CircleAvatar(
                        radius: 50,
                        backgroundColor: Colors.grey[300],
                        child: Icon(
                          Icons.person,
                          size: 50,
                          color: Colors.grey[600],
                        ),
                      ),
                      Positioned(
                        bottom: 0,
                        right: 0,
                        child: Container(
                          padding: const EdgeInsets.all(4),
                          decoration: const BoxDecoration(
                            color: AppColors.primary,
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(Icons.edit, color: Colors.white, size: 20),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Text(
                    user.fullName,
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  if (user.email.isNotEmpty) ...[
                    Text(
                      user.email,
                      style: TextStyle(
                        color: Colors.grey[600],
                        fontSize: 14,
                      ),
                    ),
                    const SizedBox(height: 4),
                  ],
                  if (user.phone.isNotEmpty) ...[
                    Text(
                      _formatPhoneNumber(user.phone),
                      style: TextStyle(
                        color: Colors.grey[600],
                        fontSize: 14,
                      ),
                    ),
                    const SizedBox(height: 4),
                  ],
                  Text(
                    'Membre depuis ${_formatDate(user.createdAt)}',
                    style: TextStyle(
                      color: Colors.grey[600],
                      fontSize: 12,
                      fontStyle: FontStyle.italic,
                    ),
                  ),
                  const SizedBox(height: 16),
                  TextButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const EditProfileScreen(),
                        ),
                      );
                    },
                    style: TextButton.styleFrom(
                      foregroundColor: AppColors.primary,
                      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                        side: const BorderSide(color: AppColors.primary),
                      ),
                    ),
                    child: const Text('Modifier le profil'),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 32),

            // Section des options
            _buildSectionTitle('Mon Compte'),
            _buildOptionItem(
              context,
              icon: Icons.shopping_bag_outlined,
              title: 'Mes Commandes',
              onTap: () {
                // Prévis a fait: Naviguer vers les commandes
              },
            ),
            _buildOptionItem(
              context,
              icon: Icons.location_on_outlined,
              title: 'Adresses',
              onTap: () {
                // Prévis a fait: Naviguer vers la gestion des adresses
              },
            ),
            _buildOptionItem(
              context,
              icon: Icons.payment_outlined,
              title: 'Moyens de paiement',
              onTap: () {
                // Prévis a fait: Naviguer vers la gestion des paiements
              },
            ),

            const SizedBox(height: 24),

            _buildSectionTitle('Préférences'),
            _buildOptionItem(
              context,
              icon: Icons.notifications_none,
              title: 'Notifications',
              onTap: () {
                //Prévis a fait: Naviguer vers les paramètres de notification
              },
            ),
            _buildOptionItem(
              context,
              icon: Icons.language,
              title: 'Langue',
              trailing: const Text('Français'),
              onTap: () {
                // Prévis a fait: Changer la langue
              },
            ),

            const SizedBox(height: 24),

            _buildSectionTitle('Aide & Support'),
            _buildOptionItem(
              context,
              icon: Icons.help_outline,
              title: 'Centre d\'aide',
              onTap: () {
                // Prévis a fait: Afficher l'aide
              },
            ),
            _buildOptionItem(
              context,
              icon: Icons.headset_mic_outlined,
              title: 'Nous contacter',
              onTap: () {
                // Prévis a fait: Contacter le support
              },
            ),

            const SizedBox(height: 32),

            // Bouton de déconnexion
            Center(
              child: TextButton(
                onPressed: () async {
                  final shouldLogout = await showDialog<bool>(
                    context: context,
                    builder: (context) => AlertDialog(
                      title: const Text('Déconnexion'),
                      content: const Text(
                        'Êtes-vous sûr de vouloir vous déconnecter ?',
                        style: AppTextStyles.body,
                      ),
                      actions: [
                        TextButton(
                          onPressed: () => Navigator.of(context).pop(false),
                          child: const Text('Annuler'),
                        ),
                        TextButton(
                          onPressed: () => Navigator.of(context).pop(true),
                          child: const Text(
                            'Se déconnecter',
                            style: TextStyle(color: Colors.red),
                          ),
                        ),
                      ],
                    ),
                  );

                  if (shouldLogout == true) {
                    await authProvider.signOut();
                    if (mounted) {
                      Navigator.pushNamedAndRemoveUntil(
                        context,
                        AppRoutes.login,
                        (route) => false,
                      );
                    }
                  }
                },
                child: const Text(
                  'Se déconnecter',
                  style: TextStyle(color: Colors.red, fontSize: 16),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.bold,
          color: Colors.black87,
        ),
      ),
    );
  }

  Widget _buildOptionItem(
    BuildContext context, {
    required IconData icon,
    required String title,
    Widget? trailing,
    required VoidCallback onTap,
  }) {
    return Card(
      elevation: 0,
      margin: const EdgeInsets.symmetric(vertical: 4),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8),
        side: BorderSide(color: Colors.grey[200]!),
      ),
      child: ListTile(
        leading: Icon(icon, color: AppColors.primary),
        title: Text(title),
        trailing:
            trailing ?? const Icon(Icons.chevron_right, color: Colors.grey),
        onTap: onTap,
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      ),
    );
  }
}
