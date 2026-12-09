import 'package:flutter/material.dart';
import 'models/user.dart';
import 'views/login_page.dart';
import 'views/home_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'MovieTask',

      // Thème Dark Pink
      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        colorSchemeSeed: const Color(0xFFDB2777),

        scaffoldBackgroundColor: const Color(0xFF180E19),

        // Barre supérieure
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF9D174D),
          foregroundColor: Colors.white,
          centerTitle: true,
        ),

        // Boutons
        filledButtonTheme: FilledButtonThemeData(
          style: FilledButton.styleFrom(
            backgroundColor: const Color(0xFFBE185D),
            foregroundColor: Colors.white,
            padding: const EdgeInsets.all(18),
          ),
        ),

        // Champs de saisie
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: const Color(0xFF2D1B2C),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(15),
          ),
        ),
      ),

      home: const AuthGate(),
    );
  }
}

class AuthGate extends StatefulWidget {
  const AuthGate({super.key});

  @override
  State<AuthGate> createState() => _AuthGateState();
}

class _AuthGateState extends State<AuthGate> {
  bool _isAuthenticated = false;
  User? _currentUser;

  // Connexion
  void login(User user) {
    setState(() {
      _currentUser = user;
      _isAuthenticated = true;
    });
  }

  // Déconnexion
  void logout() {
    setState(() {
      _currentUser = null;
      _isAuthenticated = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (_isAuthenticated && _currentUser != null) {
      return HomePage(
        user: _currentUser!,
        onLogout: logout,
      );
    }

    return LoginPage(
      onLogin: login,
    );
  }
}