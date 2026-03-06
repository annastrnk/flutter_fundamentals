import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_fundamentals/cubits/categories_screen_key_cubit.dart';
import 'package:flutter_fundamentals/models/meal.dart';
import 'package:flutter_fundamentals/screens/add_meal_screen.dart';
import 'package:flutter_fundamentals/screens/categories.dart';
import 'package:flutter_fundamentals/screens/filters.dart';
import 'package:flutter_fundamentals/screens/meal_details.dart';
import 'package:flutter_fundamentals/screens/statistics_screen.dart';
import 'package:flutter_fundamentals/screens/tabs.dart';
import 'package:flutter_fundamentals/screens/welcome_screen.dart';
import 'package:flutter_fundamentals/widgets/tabs/favorites_tab.dart';
import 'package:flutter_fundamentals/widgets/tabs/meals_tab.dart';
import 'package:go_router/go_router.dart';

final _rootNavigatorKey = GlobalKey<NavigatorState>();

enum AppPages {
  welcome('/welcome'),
  meals('/meals'),
  favorites('/favorites'),
  mealDetails('/meal-details'),
  addMeal('/add-meal'),
  filters('/filters'),
  categories('/categories'),
  statistic('/statistic');

  const AppPages(this.path);
  final String path;
}

final appRouter = GoRouter(
  initialLocation: AppPages.welcome.path,
  navigatorKey: _rootNavigatorKey,
  routes: [
    StatefulShellRoute.indexedStack(
      builder: (context, state, navigationShell) =>
          TabsScreen(navigationShell: navigationShell),
      branches: [
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: AppPages.welcome.path,
              builder: (context, state) => const WelcomeScreen(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: AppPages.categories.path,
              builder: (context, state) => BlocBuilder<CategoriesScreenKeyCubit, int>(
                builder: (context, key) => CategoriesScreen(key: ValueKey(key)),
              ),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: AppPages.meals.path,
              name: AppPages.meals.name,
              builder: (context, state) {
                final categoryId = state.extra as String?;
                return  MealsTab(categoryId:categoryId);
              } 
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: AppPages.favorites.path,
              builder: (context, state) => const FavoritesTab(),
            ),
          ],
        ),
      ],
    ),

    GoRoute(
      name: AppPages.mealDetails.name,
      path: AppPages.mealDetails.path,
      parentNavigatorKey: _rootNavigatorKey,
      builder: (context, state) {
        final meal = state.extra as Meal;
        return MealDetailsScreen(meal: meal);
      },
    ),
    GoRoute(
      name: AppPages.addMeal.name,
      path: AppPages.addMeal.path,
      parentNavigatorKey: _rootNavigatorKey,
      builder: (context, state) => const AddMealScreen(),
    ),
    GoRoute(
      name: AppPages.filters.name,
      path: AppPages.filters.path,
      parentNavigatorKey: _rootNavigatorKey,
      builder: (context, state) => const FiltersScreen(),
    ),
    GoRoute(
  path: AppPages.statistic.path,
  name: AppPages.statistic.name,
  builder: (context, state) => const StatisticsScreen(),
),
  ],
);
