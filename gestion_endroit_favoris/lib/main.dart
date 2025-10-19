import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gestion_endroit_favoris/views/endroit_interface.dart';

void main() {
  runApp(
    ProviderScope(child: const MaPage())
  );
}

class MaPage extends StatelessWidget {
  const MaPage({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
     debugShowCheckedModeBanner: false,
      home:  EndroitInterface(),
    );
  }
}

