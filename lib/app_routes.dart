import 'package:authentication/views/dashboard.dart';
import 'package:authentication/views/login.dart';
import 'package:authentication/views/signup.dart';
import 'package:get/get_navigation/src/routes/get_route.dart';

class AppRoutes {
  static const login = '/login';
  static const signup = '/signup';
  static const dashboard = '/dashboard';

  static final routes = [
    GetPage(name: login, page: () => LoginPage()),
    GetPage(name: signup, page: () => SignupScreen()),
    GetPage(name: dashboard, page: () => DashboardScreen()),
  ];
}