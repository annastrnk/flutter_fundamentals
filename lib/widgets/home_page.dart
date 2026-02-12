import 'package:flutter/material.dart';
import 'package:flutter_fundamentals/widgets/app_drawer.dart';
import 'package:flutter_fundamentals/widgets/bottom_navigation.dart';
import 'package:flutter_fundamentals/widgets/floating_button.dart';
import 'package:flutter_fundamentals/widgets/screens/screen_switcher.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Library'),
        elevation: 0,
        iconTheme: const IconThemeData(color: Color(0xff355834)),
      ),
      drawer: AppDrawer(),
      floatingActionButton: FloatingButton(),
      body: Container(
        decoration: BoxDecoration(color: Color(0xffE8E8E8)),
        child: AnimatedSwitcher(
          duration: Duration(milliseconds: 300),
          child: ScreenSwitcher(),
        ),
      ),
      bottomNavigationBar: BottomNavigation(),
    );
  }
}
