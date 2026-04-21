import 'package:flutter/material.dart';
import 'pages/home_page.dart'; // Importamos la nueva ubicación de la página

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Rick & Morty Explorer',
      theme: ThemeData(
        useMaterial3: true, 
        colorSchemeSeed: Colors.blue
      ),
      home: const PersonajesPage(),
    );
  }
}