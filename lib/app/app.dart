import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'routes.dart';
import 'theme.dart';
import '../features/auth/presentation/login_screen.dart';
import '../features/driver/presentation/driver_home_screen.dart';
import '../features/admin/presentation/admin_dashboard.dart';
import '../features/client/presentation/client_home_screen.dart';

class NjooApp extends StatelessWidget {
  final String userType;

  const NjooApp({
    super.key,
    required this.userType,
  });

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'NJO\'O',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.darkTheme,
      home: AuthWrapper(userType: userType),
      routes: AppRoutes.getRoutes(),
    );
  }
}

class AuthWrapper extends StatelessWidget {
  final String userType;

  const AuthWrapper({
    super.key,
    required this.userType,
  });

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<AuthState>(
      stream: Supabase.instance.client.auth.onAuthStateChange,
      builder: (context, snapshot) {

        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }

        final session = snapshot.data?.session;

        if (session == null) {
          return const LoginScreen();
        }

        // Utilise le type passé par main_xxx.dart
        switch (userType) {
          case 'driver':
            return const DriverHomeScreen();
          case 'admin':
            return const AdminDashboard();
          case 'passenger':
          default:
            return const ClientHomeScreen();
        }
      },
    );
  }
}
