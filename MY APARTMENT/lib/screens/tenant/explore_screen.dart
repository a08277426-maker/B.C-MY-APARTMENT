import 'package:flutter/material.dart';
import 'dart:ui';
import 'package:carousel_slider/carousel_slider.dart';
import 'unit_details.dart';

class ExploreScreen extends StatefulWidget {
  @override
  _ExploreScreenState createState() => _ExploreScreenState();
}

class _ExploreScreenState extends State<ExploreScreen> with SingleTickerProviderStateMixin {
  final List<Map<String,dynamic>> properties = [
    {
      "name": "Sunset Apartments",
      "location": "Kanamkemer",
      "price": 12000,
      "isVacant": true,
      "images": [
        "https://i.imgur.com/7Q1gk3Z.jpg",
        "https://i.imgur.com/2nCt3Sbl.jpg"
      ]
    },
    {
      "name": "Desert View",
      "location": "Nawoitorong",
      "price": 15000,
      "isVacant": false,
      "images": [
        "https://i.imgur.com/4YQmKfJ.jpg",
        "https://i.imgur.com/3g7nmJC.jpg"
      ]
    }
  ];

  bool filterVisible = false;
  late AnimationController _controller;

  @override
  void initState(){
    _controller = AnimationController(vsync: this, duration: Duration(milliseconds:600));
    super.initState();
  }

  void toggleFilter(){
    setState(()=> filterVisible = !filterVisible);
    filterVisible ? _controller.forward() : _controller.reverse();
  }

  @override
  void dispose(){
    _controller.dispose();
    super.dispose();
  }

  Widget buildPropertyCard(Map property){
    return GestureDetector(
      onTap: (){ Navigator.push(context, MaterialPageRoute(builder: (_) => UnitDetailsScreen(property: property))); },
      child: AnimatedContainer(
        duration: Duration(milliseconds:300),
        margin: EdgeInsets.only(bottom:20),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: property['isVacant'] ? Colors.greenAccent : Colors.redAccent, width: 1.5),
          color: Colors.white.withOpacity(0.03),
          boxShadow: [BoxShadow(color: property['isVacant'] ? Colors.greenAccent.withOpacity(0.12) : Colors.redAccent.withOpacity(0.12), blurRadius:12)]
        ),
        child: Column(
          children: [
            CarouselSlider(items: property['images'].map<Widget>((img){
              return ClipRRect(borderRadius: BorderRadius.only(topLeft: Radius.circular(18), topRight: Radius.circular(18)), child: Image.network(img, fit: BoxFit.cover, width: double.infinity, height: 160));
            }).toList(), options: CarouselOptions(height:160, viewportFraction:1.0, autoPlay:true, autoPlayInterval: Duration(seconds:4))),
            Padding(padding: EdgeInsets.all(12), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children:[
              Text(property['name'], style: TextStyle(color: Color(0xFF00E0FF), fontSize:18, fontWeight: FontWeight.bold)),
              SizedBox(height:6),
              Text(property['location'], style: TextStyle(color: Color(0xFFFFB300))),
              SizedBox(height:6),
              Text("Ksh \${property['price']}", style: TextStyle(color: Colors.white)),
              SizedBox(height:8),
              Container(padding: EdgeInsets.symmetric(horizontal:8, vertical:4), decoration: BoxDecoration(color: property['isVacant'] ? Colors.green : Colors.red, borderRadius: BorderRadius.circular(8)), child: Text(property['isVacant'] ? "VACANT" : "OCCUPIED", style: TextStyle(color: Colors.black)))
            ]))
          ],
        ),
      ),
    );
  }

  Widget buildFilterPanel(){
    return SizeTransition(sizeFactor: CurvedAnimation(parent: _controller, curve: Curves.easeInOut), axisAlignment: -1.0, child:
      Container(padding: EdgeInsets.all(12), decoration: BoxDecoration(color: Colors.white.withOpacity(0.03), borderRadius: BorderRadius.circular(16), border: Border.all(color: Color(0xFF00E0FF), width:1.2)),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children:[
          Text("Price Range", style: TextStyle(color: Color(0xFF00E0FF))),
          RangeSlider(values: RangeValues(5000,20000), min:0, max:50000, activeColor: Color(0xFF00E0FF), inactiveColor: Colors.white24, onChanged: (v){}),
          Wrap(spacing:8, children: ["Apartment","Studio","House"].map((type) => ChoiceChip(label: Text(type), selected:false, selectedColor: Color(0xFF00E0FF), onSelected: (v){})).toList())
        ])
      )
    );
  }

  @override
  Widget build(BuildContext context){
    return Scaffold(
      backgroundColor: Color(0xFF0A0F14),
      appBar: AppBar(title: Text("Explore Apartments"), backgroundColor: Colors.transparent, elevation:0, actions:[
        IconButton(icon: Icon(Icons.filter_list, color: Color(0xFF00E0FF)), onPressed: toggleFilter)
      ]),
      body: Padding(padding: EdgeInsets.all(12), child: Column(children:[
        buildFilterPanel(),
        SizedBox(height:10),
        Expanded(child: ListView.builder(itemCount: properties.length, itemBuilder: (c,i)=> buildPropertyCard(properties[i])))
      ]))
    );
  }
}
