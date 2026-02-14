import 'package:flutter/material.dart';

// Auth
import '../features/auth/presentation/login_screen.dart';
import '../features/auth/presentation/register_screen.dart';

// Client
import '../features/client/presentation/client_home_screen.dart';
import '../features/client/presentation/history_screen.dart';
import '../features/client/presentation/profile_screen.dart';

// Driver
import '../features/driver/presentation/driver_home_screen.dart';
import '../features/driver/presentation/ride_request_screen.dart';
import '../features/driver/presentation/earnings_screen.dart';

// Admin
import '../features/admin/presentation/admin_dashboard.dart';
import '../features/admin/presentation/drivers_validation_screen.dart';
import '../features/admin/presentation/users_management_screen.dart';

class AppRoutes {
  static Map<String, WidgetBuilder> getRoutes() {
    return {
      // 🔐 AUTH
      '/login': (context) => const LoginScreen(),
      '/register': (context) => const RegisterScreen(),

      // 👤 PASSENGER
      '/passenger/home': (context) => const ClientHomeScreen(),
      '/passenger/history': (context) => const HistoryScreen(),
      '/passenger/profile': (context) => const ProfileScreen(),

      // 🚗 DRIVER
      '/driver/home': (context) => const DriverHomeScreen(),
      '/driver/requests': (context) => const RideRequestScreen(),
      '/driver/earnings': (context) => const EarningsScreen(),

      // 👨‍💼 ADMIN
      '/admin/dashboard': (context) => const AdminDashboard(),
      '/admin/validation': (context) => const DriversValidationScreen(),
      '/admin/users': (context) => const UsersManagementScreen(),
    };
  }
}