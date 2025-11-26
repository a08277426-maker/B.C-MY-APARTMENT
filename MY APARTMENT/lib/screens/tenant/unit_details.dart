import 'package:flutter/material.dart';
import 'package:carousel_slider/carousel_slider.dart';

class UnitDetailsScreen extends StatelessWidget {
  final Map<String,dynamic> property;
  UnitDetailsScreen({required this.property});

  @override
  Widget build(BuildContext context){
    return Scaffold(
      backgroundColor: Color(0xFF0A0F14),
      appBar: AppBar(title: Text(property['name']), backgroundColor: Colors.transparent, elevation:0),
      body: Column(children:[
        CarouselSlider(items: property['images'].map<Widget>((img)=> Image.network(img, fit: BoxFit.cover, width: double.infinity)).toList(), options: CarouselOptions(height:250, viewportFraction:1.0)),
        Expanded(child: Container(padding: EdgeInsets.all(20), decoration: BoxDecoration(color: Colors.white.withOpacity(0.03), borderRadius: BorderRadius.only(topLeft: Radius.circular(18), topRight: Radius.circular(18)), border: Border.all(color: Color(0xFF00E0FF), width:1.2)), child:
          Column(crossAxisAlignment: CrossAxisAlignment.start, children:[
            Text(property['name'], style: TextStyle(color: Color(0xFF00E0FF), fontSize:20, fontWeight: FontWeight.bold)),
            SizedBox(height:8),
            Text(property['location'], style: TextStyle(color: Color(0xFFFFB300))),
            SizedBox(height:8),
            Text("Ksh \${property['price']}", style: TextStyle(color: Colors.white, fontSize:18)),
            SizedBox(height:12),
            Row(mainAxisAlignment: MainAxisAlignment.spaceEvenly, children:[
              ElevatedButton(onPressed: (){}, child: Text("Book Viewing"), style: ElevatedButton.styleFrom(primary: Color(0xFF00E0FF), padding: EdgeInsets.symmetric(horizontal:20, vertical:12))),
              ElevatedButton(onPressed: (){}, child: Text("Favorite"), style: ElevatedButton.styleFrom(primary: Color(0xFFFFB300), padding: EdgeInsets.symmetric(horizontal:20, vertical:12)))
            ])
          ])
        ))
      ])
    );
  }
}
