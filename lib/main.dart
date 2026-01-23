import 'package:flutter/material.dart';
import 'package:flutter_fundamentals/home_screen.dart';
import 'package:flutter_fundamentals/navigation_list.dart';

void main() {
  runApp(
    MaterialApp(
      home: Scaffold(
        body: Container(
          decoration: BoxDecoration(
            color: Colors.white),
          child: HomeScreen(),
        ),
        bottomNavigationBar: NavigationList(),
      ),
    ),
  );
}
