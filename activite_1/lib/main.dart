import 'package:activite_1/pages/mapremiere_page.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(
        primarySwatch: Colors.blue,
        scaffoldBackgroundColor: Color(0xFFF8F8F8),
      ),
      debugShowCheckedModeBanner: false,
      title: "Streaming app",
      home: MapremierePage(),
    );
  }
}
