import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'core/constants/colors.dart';
import 'core/constants/text_styles.dart';
import 'core/routes/app_routes.dart';
import 'firebase_options.dart';
import 'providers/auth_provider.dart';
import 'providers/cart_provider.dart';
import 'providers/category_provider.dart';
import 'providers/favorite_provider.dart';
import 'providers/order_provider.dart';
import 'providers/product_provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Initialiser Firebase de manière robuste
  await _initializeFirebase();
  
  // Créer les instances des providers une seule fois
  final authProvider = AuthProvider();
  final productProvider = ProductProvider();
  final categoryProvider = CategoryProvider();
  final favoriteProvider = FavoriteProvider();
  final cartProvider = CartProvider();
  final orderProvider = OrderProvider();
  
  // Démarrer l'application avec les providers
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider<AuthProvider>.value(value: authProvider),
        ChangeNotifierProvider<ProductProvider>.value(value: productProvider),
        ChangeNotifierProvider<CategoryProvider>.value(value: categoryProvider),
        ChangeNotifierProvider<FavoriteProvider>.value(value: favoriteProvider),
        ChangeNotifierProvider<CartProvider>.value(value: cartProvider),
        ChangeNotifierProvider<OrderProvider>.value(value: orderProvider)
      ],
      child: const HamilaElectroApp(),
    ),
  );
}

Future<void> _initializeFirebase() async {
  try {
    // Vérifier si une instance par défaut existe déjà
    bool isInitialized = false;
    try {
      // Si cette instruction ne lève pas d'exception, Firebase est déjà initialisé
      Firebase.app();
      isInitialized = true;
      debugPrint('Firebase est déjà initialisé');
    } catch (e) {
      // Firebase n'est pas initialisé, on continue
      debugPrint('Firebase n\'est pas encore initialisé, initialisation en cours...');
    }
    
    if (!isInitialized) {
      await Firebase.initializeApp(
        name: 'HamilaElectro', // Donner un nom unique à l'application Firebase
        options: DefaultFirebaseOptions.currentPlatform,
      );
      debugPrint('Firebase initialisé avec succès');
    }
  } catch (e) {
    debugPrint('Erreur lors de l\'initialisation de Firebase: $e');
    // Relancer l'erreur pour arrêter l'application si Firebase est critique
    rethrow;
  }
}

class HamilaElectroApp extends StatefulWidget {
  const HamilaElectroApp({super.key});

  @override
  State<HamilaElectroApp> createState() => _HamilaElectroAppState();
}

class _HamilaElectroAppState extends State<HamilaElectroApp> {
  @override
  void initState() {
    super.initState();
    // Initialisation supplémentaire si nécessaire
  }

  @override
  void dispose() {
    // Nettoyage si nécessaire
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: AppRoutes.login,
      onGenerateRoute: AppRoutes.generateRoute,
      title: 'Hamila Electro',
      theme: ThemeData(
        primaryColor: AppColors.primary,
        scaffoldBackgroundColor: AppColors.thirdly,
        fontFamily: 'Roboto',
        colorScheme: ColorScheme.fromSeed(
          seedColor: AppColors.primary,
          primary: AppColors.primary,
          secondary: AppColors.secondary,
        ),
        textTheme: const TextTheme(
          headlineLarge: AppTextStyles.h1,
          headlineMedium: AppTextStyles.h2,
          bodyMedium: AppTextStyles.body,
          bodySmall: AppTextStyles.caption,
        ),
      ),
    );
  }
}
