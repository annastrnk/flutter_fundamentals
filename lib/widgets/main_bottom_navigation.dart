import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_fundamentals/cubits/nav_cubit.dart';

class MainBottomNavigation extends StatelessWidget {
  const MainBottomNavigation({super.key});

  static const _navItems = [
    BottomNavigationBarItem(icon: Icon(Icons.home_outlined), label: 'Home'),
    BottomNavigationBarItem(
      icon: Icon(Icons.restaurant_outlined),
      label: 'Meals',
    ),
    BottomNavigationBarItem(icon: Icon(Icons.star_outline), label: 'Favorites'),
  ];

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<NavCubit, int>(
      builder: (context, selectedIndex) {
        return BottomNavigationBar(
          items: _navItems,
          currentIndex: selectedIndex,
          onTap: (index) => context.read<NavCubit>().updateIndex(index),
        );
      },
    );
  }
}
