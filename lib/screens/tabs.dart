import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_fundamentals/cubits/nav_cubit.dart';
import 'package:flutter_fundamentals/screens/welcome_screen.dart';
import 'package:flutter_fundamentals/widgets/drawer/main_drawer.dart';
import 'package:flutter_fundamentals/widgets/gradient_container.dart';
import 'package:flutter_fundamentals/widgets/main_bottom_navigation.dart';
import 'package:flutter_fundamentals/widgets/tabs/favorites_tab.dart';
import 'package:flutter_fundamentals/widgets/tabs/meals_tab.dart';

class TabsScreen extends StatelessWidget {
  const TabsScreen({super.key});

  static final List<Map<String, dynamic>> _pagesConfig = [
    {
      'title': 'Welcome',
      'page': (BuildContext context) => WelcomeScreen(
        onTapExplore: () => context.read<NavCubit>().updateIndex(1),
      ),
    },
    {
      'title': 'All Tasty Meals',
      'page': (BuildContext context) => const MealsTab(),
    },
    {
      'title': 'Your Favorites',
      'page': (BuildContext context) => const FavoritesTab(),
    },
  ];

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<NavCubit, int>(
      builder: (context, selectedIndex) {
        final currentConfig = _pagesConfig[selectedIndex];
        return Scaffold(
          appBar: AppBar(title: Text(currentConfig['title'])),
          drawer: MainDrawer(),
          body: GradientContainer(child: currentConfig['page'](context)),
          floatingActionButton: FloatingActionButton(
            onPressed: () {
              print('Add recipe');
            },
            backgroundColor: Colors.orange,
            foregroundColor: Colors.white,
            child: const Icon(Icons.add),
          ),
          bottomNavigationBar: const MainBottomNavigation(),
        );
      },
    );
  }
}
