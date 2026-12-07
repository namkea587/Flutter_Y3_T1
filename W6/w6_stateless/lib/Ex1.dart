import 'package:flutter/material.dart';


void main(){
  runApp(
    MaterialApp(
      home: Scaffold(
        backgroundColor: Colors.grey,
        appBar: AppBar(
          title: const Text("Myhobbies"),
          backgroundColor: Colors.red,
        ),
        body: Padding(padding: const EdgeInsets.all(10),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: const [
            HobbyCard(tittle: "travel", icon: Icons.travel_explore_sharp, color: Colors.green,),
            SizedBox(height: 10),
            HobbyCard(tittle: "Skating", icon: Icons.skateboarding),            
          ],
        )),
      ),
    )
  );
}
class HobbyCard extends StatelessWidget{
    final String tittle;
    final IconData icon;
    final Color color;

    const HobbyCard({
      super.key,
      required this.tittle,
      required this.icon,
      this.color = Colors.blue,
    });

    @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Container(
      padding: const EdgeInsets.all(30),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        children: [
          Icon(
            icon, size: 40, color: Colors.white,
          ),
          const SizedBox(width: 30,),
          Text(
            tittle,
            style: const TextStyle(color: Colors.white, fontSize: 10),
          )
        ],
      ),
    );
  }
  }