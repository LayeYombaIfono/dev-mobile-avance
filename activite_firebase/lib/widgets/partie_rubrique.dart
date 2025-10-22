import 'package:flutter/cupertino.dart';

class PartieRubrique extends StatelessWidget {
  const PartieRubrique({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(20),
      child: Column(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(10.0),
            child: Image(
              image: AssetImage("assets/images/image2.jpg"),
              width: 400,
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Text("Rubriques image"),
          ),
        ],
      ),
    );
  }
}
