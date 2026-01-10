import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class Person {
  String _firstName;
  String _lastName;

   Person({
    required String firstName,
    required String lastName,
  })  : _firstName = firstName,
        _lastName = lastName;


  String get fullName => '$_firstName $_lastName';

  set firstName(String value) {
    _firstName = value;
  }

  set lastName(String value) {
    _lastName = value;
  }
}


class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
   final person = Person(
      firstName: 'Anna',
      lastName: 'Starenka',
    );

    return MaterialApp(
      home: Scaffold(
        body: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [
                Color.fromARGB(255, 22, 101, 48),
                Color.fromARGB(255, 36, 195, 87),
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          child: Center(
            child: Text(
              person.fullName,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 28,
              ),
            ),
          ),
        ),
      ),
    );
  }
}