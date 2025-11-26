import 'package:flutter/material.dart';
import 'theme/theme.dart';
import 'screens/auth/login_screen.dart';
import 'services/database_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await DatabaseService.seedDeveloperIfNeeded();
  runApp(TurkanaRentalsApp());
}

class TurkanaRentalsApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'TurkanaRentals',
      theme: FuturisticTheme.lightTheme,
      home: LoginScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}
