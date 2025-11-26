import 'package:flutter/material.dart';
import 'add_property_screen.dart';
import 'add_unit_screen.dart';

class LandlordDashboard extends StatelessWidget {
  @override
  Widget build(BuildContext context){
    return Scaffold(
      backgroundColor: Color(0xFF0A0F14),
      appBar: AppBar(title: Text("Landlord Dashboard"), backgroundColor: Colors.transparent, elevation:0),
      body: Padding(padding: EdgeInsets.all(12), child: Column(children:[
        ElevatedButton(onPressed: (){ Navigator.push(context, MaterialPageRoute(builder: (_) => AddPropertyScreen())); }, child: Text("Add Property")),
        SizedBox(height:12),
        ElevatedButton(onPressed: (){ Navigator.push(context, MaterialPageRoute(builder: (_) => AddUnitScreen(landlordProperties: ['Sunset Apartments'] ))); }, child: Text("Add Unit"))
      ]))
    );
  }
}
