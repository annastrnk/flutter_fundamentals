import 'package:flutter/material.dart';
import 'package:flutter_fundamentals/home_page.dart';

void main() {
  runApp(const MyBookApp());
}

class MyBookApp extends StatelessWidget {
  const MyBookApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Book Library',
      home: const HomePage(),
    );
  }
}
