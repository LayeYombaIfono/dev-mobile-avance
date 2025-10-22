import 'package:flutter/material.dart';

class PartieIcone extends StatelessWidget {
  const PartieIcone({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(top: 20),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          Container(
            child: Column(
              children: [
                Icon(Icons.phone, color: Colors.pink),
                SizedBox(height: 5),
                Text("TEL", style: TextStyle(color: Colors.pink)),
              ],
            ),
          ),
          Container(
            child: Column(
              children: [
                Icon(Icons.email, color: Colors.pink),
                SizedBox(height: 5),
                Text("EMAIL", style: TextStyle(color: Colors.pink)),
              ],
            ),
          ),
          Container(
            child: Column(
              children: [
                Icon(Icons.share, color: Colors.pink),
                SizedBox(height: 5),
                Text("PARTAGE", style: TextStyle(color: Colors.pink)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
