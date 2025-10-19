import 'dart:io';

import 'package:flutter/material.dart';
import 'package:gestion_endroit_favoris/models/endroit.dart';
import 'package:gestion_endroit_favoris/views/endroit_detail.dart';

class EndroitsList extends StatelessWidget {
  final List<Endroit> endroits;

  const EndroitsList({super.key, required this.endroits});

  @override
  Widget build(BuildContext context) {
    if (endroits.isEmpty) {
      return const Center(
        child: Text(
          'Pas d\'endroits favoris pour le moment 😭',
          style: TextStyle(fontSize: 28, color: Colors.black45),
          textAlign: TextAlign.center,
        ),
      );
    }

    return ListView.builder(
      itemCount: endroits.length,
      itemBuilder: (context, index) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 12.0),
        child: ListTile(
          title: Text(endroits[index].nom),
          leading: endroits[index].imagePath != null
              ? ClipOval(
                  child: Image.file(
                    File(endroits[index].imagePath!),
                    width: 50,
                    height: 50,
                    fit: BoxFit.cover,
                  ),
                )
              : CircleAvatar(
                  radius: 30,
                  child: Icon(
                    Icons.place,
                    size: 33,
                    color: Colors.lightBlueAccent,
                  ),
                ),
          onTap: () {
            Navigator.of(context).push(
              MaterialPageRoute(
                builder: (_) => EndroitDetail(endroit: endroits[index]),
              ),
            );
          },
        ),
      ),
    );
  }
}
