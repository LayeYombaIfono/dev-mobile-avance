import 'package:flutter/material.dart';
import 'package:hamila_electro/models/product.dart';
import 'package:hamila_electro/screens/cart/cart_screen.dart';
import 'package:hamila_electro/screens/product/product_detail_screen.dart';
import 'package:hamila_electro/screens/product/product_list_screen.dart';

import '../../screens/auth/login_screen.dart';
import '../../screens/auth/otp_screen.dart';
import '../../screens/auth/register_screen.dart';
import '../../screens/home/home_screen.dart';
import '../../screens/profile/profile_screen.dart';

class AppRoutes {
  static const String login = '/login';
  static const String otp = '/otp';
  static const String register = '/register';
  static const String home = '/home';
  static const String products = '/products';
  static const String productDetail = '/product-detail';
  static const String favorites = '/favorites';
  static const String pannier = '/pannier';
  static const String profile = '/profile';

  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case login:
        return MaterialPageRoute(builder: (_) => LoginScreen());

      case otp:
        final args = settings.arguments as Map<String, dynamic>?;
        if (args == null) {
          return MaterialPageRoute(
            builder: (_) => const Scaffold(
              body: Center(child: Text("Arguments OTP manquants")),
            ),
          );
        }
        return MaterialPageRoute(
          builder: (_) => OtpScreen(
            phone: args['phone'],
            verificationId: args['verificationId'],
          ),
        );

      case register:
        final args = settings.arguments as Map<String, dynamic>?;
        if (args == null || args['uid'] == null || args['phone'] == null) {
          return MaterialPageRoute(
            builder: (_) => const Scaffold(
              body: Center(child: Text("Arguments Inscription manquants")),
            ),
          );
        }
        return MaterialPageRoute(
          builder: (_) =>
              RegisterScreen(uid: args['uid'], phone: args['phone']),
        );

      case home:
        return MaterialPageRoute(builder: (_) => const HomeScreen());

      case profile:
        return MaterialPageRoute(builder: (_) => const ProfileScreen());

      case products:
        final args = settings.arguments as Map<String, dynamic>? ?? {};
        return MaterialPageRoute(
          builder: (_) => ProductListScreen(
            categoryId: args['categoryId'] ?? '',
            categoryName: args['categoryName'] ?? 'Catégorie inconnue',
          ),
        );

      case productDetail:
        final product = settings.arguments as Product?;
        if (product == null) {
          return _errorRoute('Produit non trouvé');
        }
        return MaterialPageRoute(
          builder: (_) =>
              ProductDetailScreen(product: product, isLoading: false),
        );

      case pannier:
        return MaterialPageRoute(builder: (_) => const CartScreen());

      default:
        return MaterialPageRoute(
          builder: (_) =>
              const Scaffold(body: Center(child: Text("Route non trouvée"))),
        );
    }
  }

  static Route<dynamic> _errorRoute(String message) {
    return MaterialPageRoute(
      builder: (_) => Scaffold(
        appBar: AppBar(title: const Text('Erreur')),
        body: Center(child: Text(message)),
      ),
    );
  }
}
