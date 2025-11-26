import 'package:flutter/material.dart';
import '../../theme/theme.dart';
import '../../services/database_service.dart';
import '../developer/developer_dashboard.dart';
import '../tenant/explore_screen.dart';
import '../landlord/dashboard_screen.dart';

class LoginScreen extends StatefulWidget {
  @override
  _LoginScreenState createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _loading = false;

  void loginUser() async {
    setState(()=> _loading = true);
    String email = _emailController.text.trim();
    String password = _passwordController.text;
    if (email.isEmpty || password.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Email and password required')));
      setState(()=> _loading = false);
      return;
    }

    final user = await DatabaseService.login(email, password);

    if (user != null) {
      if (user.role == 'Developer') {
        Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => DeveloperDashboard()));
      } else if (user.role == 'Landlord') {
        Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => LandlordDashboard()));
      } else {
        Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => ExploreScreen()));
      }
    } else {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Invalid credentials')));
    }

    setState(()=> _loading = false);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF0A0F14),
      body: Center(
        child: Container(
          width: 420,
          padding: EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Color(0xFF111821).withOpacity(0.9),
            borderRadius: BorderRadius.circular(18),
            boxShadow: [BoxShadow(color: Color(0xFF00E0FF).withOpacity(0.2), blurRadius: 20)],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text('TurkanaRentals', style: Theme.of(context).textTheme.headline1),
              SizedBox(height: 16),
              TextField(controller: _emailController, decoration: InputDecoration(hintText: 'Email', prefixIcon: Icon(Icons.email, color: Color(0xFF00E0FF)))),
              SizedBox(height: 12),
              TextField(controller: _passwordController, obscureText: true, decoration: InputDecoration(hintText: 'Password', prefixIcon: Icon(Icons.lock, color: Color(0xFF00E0FF)))),
              SizedBox(height: 18),
              _loading ? CircularProgressIndicator(color: Color(0xFF00E0FF)) :
              ElevatedButton(onPressed: loginUser, child: Padding(padding: EdgeInsets.symmetric(horizontal:24, vertical:12), child: Text('Login'))),
            ],
          ),
        ),
      ),
    );
  }
}
