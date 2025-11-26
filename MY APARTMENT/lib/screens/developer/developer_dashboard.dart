import 'package:flutter/material.dart';

class DeveloperDashboard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF0A0F14),
      appBar: AppBar(title: Text('Developer Dashboard'), backgroundColor: Color(0xFF0A0F14)),
      body: Center(
        child: Text('Developer access - full tools here', style: TextStyle(color: Color(0xFF00E0FF), fontSize: 18)),
      ),
    );
  }
}
