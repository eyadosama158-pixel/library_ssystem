import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'providers/library_state.dart';
import 'providers/auth_state.dart';
import 'theme/app_theme.dart';
import 'screens/auth/login_screen.dart';
import 'screens/dashboard_screen.dart';

void main() {
  runApp(const LmsApp());
}

class LmsApp extends StatelessWidget {
  const LmsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthState()),
        ChangeNotifierProvider(create: (_) => LibraryState()),
      ],
      child: Consumer2<AuthState, LibraryState>(
        builder: (context, auth, library, _) {
          return MaterialApp(
            debugShowCheckedModeBanner: false,
            title: 'Library Management System',
            theme: AppTheme.lightTheme,
            darkTheme: AppTheme.darkTheme,
            themeMode: library.themeMode,
            home: auth.isAuthenticated
                ? const DashboardScreen()
                : const LoginScreen(),
          );
        },
      ),
    );
  }
}
