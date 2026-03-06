import 'package:flutter/material.dart';
import 'package:flutter_fundamentals/widgets/drawer/main_drawer.dart';
import 'package:flutter_fundamentals/widgets/gradient_container.dart';
import 'package:flutter_fundamentals/widgets/main_bottom_navigation.dart';
import 'package:flutter_fundamentals/widgets/main_floating_button.dart';
import 'package:go_router/go_router.dart';

class TabsScreen extends StatelessWidget {
  const TabsScreen({super.key, required this.navigationShell});

  final StatefulNavigationShell navigationShell;

  String _getTitle(int index) {
    switch (index) {
      case 0:
        return 'Welcome';
      case 1:
        return 'Categories' ;
      case 2:
        return 'All Tasty Meals';
        case 3:
        return 'Your Favorites';
      default:
        return 'Meals App';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(_getTitle(navigationShell.currentIndex))),
      drawer: MainDrawer(),
      body: GradientContainer(child: navigationShell),
      floatingActionButton: MainFloatingButton(),
      bottomNavigationBar: MainBottomNavigation(
        navigationShell: navigationShell,
      ),
    );
  }
}
