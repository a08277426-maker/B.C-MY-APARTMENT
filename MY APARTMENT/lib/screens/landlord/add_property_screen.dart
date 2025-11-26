import 'package:flutter/material.dart';
import 'dart:ui';

class AddPropertyScreen extends StatefulWidget {
  @override
  _AddPropertyScreenState createState() => _AddPropertyScreenState();
}

class _AddPropertyScreenState extends State<AddPropertyScreen> {
  final _formKey = GlobalKey<FormState>();
  String name='', location='', description='';
  List<String> images = [];

  void submit(){
    if (_formKey.currentState!.validate()){
      // Save property (connect to DB)
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Property added'), backgroundColor: Colors.green));
    }
  }

  @override
  Widget build(BuildContext context){
    return Scaffold(backgroundColor: Color(0xFF0A0F14), appBar: AppBar(title: Text('Add Property'), backgroundColor: Colors.transparent, elevation:0),
      body: Center(child: SingleChildScrollView(child: Container(padding: EdgeInsets.all(18), margin: EdgeInsets.all(12), decoration: BoxDecoration(color: Colors.white.withOpacity(0.03), borderRadius: BorderRadius.circular(16), border: Border.all(color: Color(0xFF00E0FF))), child:
        Form(key: _formKey, child: Column(children:[
          TextFormField(decoration: InputDecoration(labelText: 'Property Name'), validator: (v)=> v!.isEmpty? 'Required':null, onChanged: (v)=> name=v),
          SizedBox(height:12),
          TextFormField(decoration: InputDecoration(labelText: 'Location'), validator: (v)=> v!.isEmpty? 'Required':null, onChanged: (v)=> location=v),
          SizedBox(height:12),
          TextFormField(decoration: InputDecoration(labelText: 'Description'), maxLines:4, onChanged: (v)=> description=v),
          SizedBox(height:16),
          ElevatedButton(onPressed: submit, child: Text('Save Property'))
        ]))
      ))));
  }
}
