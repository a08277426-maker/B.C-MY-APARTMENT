import 'package:flutter/material.dart';
import 'dart:ui';

class AddUnitScreen extends StatefulWidget {
  final List<String> landlordProperties;
  AddUnitScreen({required this.landlordProperties});
  @override
  _AddUnitScreenState createState() => _AddUnitScreenState();
}

class _AddUnitScreenState extends State<AddUnitScreen> {
  final _formKey = GlobalKey<FormState>();
  String selectedProperty='';
  String unitName=''; int bedrooms=1; int bathrooms=1; bool furnished=false; double price=10000; bool vacant=true;
  List<String> amenities = [];

  @override
  void initState(){ super.initState(); selectedProperty = widget.landlordProperties.isNotEmpty ? widget.landlordProperties[0] : ''; }

  void submit(){
    if (_formKey.currentState!.validate()){
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Unit added'), backgroundColor: Colors.green));
    }
  }

  @override
  Widget build(BuildContext context){
    return Scaffold(backgroundColor: Color(0xFF0A0F14), appBar: AppBar(title: Text('Add Unit'), backgroundColor: Colors.transparent, elevation:0),
      body: Center(child: SingleChildScrollView(child: Container(padding: EdgeInsets.all(18), margin: EdgeInsets.all(12), decoration: BoxDecoration(color: Colors.white.withOpacity(0.03), borderRadius: BorderRadius.circular(16), border: Border.all(color: Color(0xFF00E0FF))), child:
        Form(key: _formKey, child: Column(children:[
          DropdownButtonFormField<String>(value: selectedProperty, items: widget.landlordProperties.map((p)=> DropdownMenuItem(child: Text(p), value: p)).toList(), onChanged: (v)=> setState(()=> selectedProperty=v!)),
          SizedBox(height:12),
          TextFormField(decoration: InputDecoration(labelText: 'Unit Name / Number'), validator: (v)=> v!.isEmpty? 'Required':null, onChanged: (v)=> unitName=v),
          SizedBox(height:12),
          Row(children:[ Expanded(child: DropdownButtonFormField<int>(value: bedrooms, items: List.generate(5, (i)=> DropdownMenuItem(child: Text('${i+1}'), value: i+1)).toList(), onChanged: (v)=> setState(()=> bedrooms=v!))), SizedBox(width:12), Expanded(child: DropdownButtonFormField<int>(value: bathrooms, items: List.generate(5, (i)=> DropdownMenuItem(child: Text('${i+1}'), value: i+1)).toList(), onChanged: (v)=> setState(()=> bathrooms=v!)))]),
          SizedBox(height:12),
          SwitchListTile(title: Text('Furnished'), value: furnished, onChanged: (v)=> setState(()=> furnished=v)),
          SizedBox(height:12),
          TextFormField(decoration: InputDecoration(labelText: 'Price'), keyboardType: TextInputType.number, validator: (v)=> v!.isEmpty? 'Required':null, onChanged: (v)=> price = double.tryParse(v) ?? 0),
          SizedBox(height:16),
          ElevatedButton(onPressed: submit, child: Text('Save Unit'))
        ]))
      ))));
  }
}
