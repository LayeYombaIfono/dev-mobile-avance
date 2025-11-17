import 'dart:async';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:hamila_sante/features/measure/measure_form_page.dart';
import 'package:hamila_sante/features/dashboard/dashboard_page.dart';
import 'package:hamila_sante/features/agenda/agenda_page.dart';

import '../features/home/home_page.dart';
import '../features/auth/signup_page.dart';
import '../features/auth/login_page.dart' as login_ui;
import '../features/auth/otp_page.dart';
import '../features/profile/profile_page.dart';


// Simple placeholder page for splash
class SplashPage extends StatelessWidget {
  const SplashPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(child: CircularProgressIndicator()),
    );
  }
}

class GoRouterRefreshStream extends ChangeNotifier {
  GoRouterRefreshStream(Stream<dynamic> stream) {
    _subscription = stream.asBroadcastStream().listen((_) => notifyListeners());
  }
  late final StreamSubscription<dynamic> _subscription;
  @override
  void dispose() {
    _subscription.cancel();
    super.dispose();
  }
}

final GoRouter appRouter = GoRouter(
  initialLocation: '/',
  refreshListenable: GoRouterRefreshStream(
    FirebaseAuth.instance.authStateChanges(),
  ),
  redirect: (context, state) {
    // Pour le moment, redirige toujours vers /home
    final loc = state.matchedLocation;
    
    // Si on est sur la page d'accueil, on redirige vers /home
    if (loc == '/') {
      return '/home';
    }
    
    // Pour le reste, on laisse passer
    return null;
  },
  routes: <RouteBase>[
    GoRoute(
      path: '/',
      builder: (context, state) => const SplashPage(),
    ),
    GoRoute(
      path: '/login',
      builder: (context, state) => const login_ui.LoginPage(),
    ),
    GoRoute(
      path: '/signup',
      builder: (context, state) => const SignupPage(),
    ),
    GoRoute(
      path: '/otp',
      builder: (context, state) {
        final extra = state.extra as Map<String, dynamic>?;
        final verificationId = extra?['verificationId'] as String?;
        final resendToken = extra?['resendToken'] as int?;
        final phone = extra?['phone'] as String?;
        return OtpPage(
          verificationId: verificationId ?? '',
          phone: phone ?? '',
          resendToken: resendToken,
        );
      },
    ),
    GoRoute(
      path: '/home',
      builder: (context, state) => const HomePage(),
    ),
    GoRoute(
      path: '/profile',
      builder: (context, state) => const ProfilePage(),
    ),
    GoRoute(
      path: '/dashboard',
      builder: (context, state) => const DashboardPage(),
    ),
    GoRoute(
      path: '/measure',
      builder: (context, state) => const MeasureFormPage(),
    ),
    GoRoute(
      path: '/agenda',
      builder: (context, state) => const AgendaPage(),
    ),
  ],
);

