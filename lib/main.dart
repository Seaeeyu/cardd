import 'package:flutter/material.dart';
// Using default ThemeData to avoid unresolved theme class issues
import 'package:cardd/home.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData.light(),
      home: const Home(),
    ); // MaterialApp
  }
}
