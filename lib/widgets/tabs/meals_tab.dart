import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_fundamentals/cubits/filrers_cubit/filters_cubit.dart';
import 'package:flutter_fundamentals/cubits/filrers_cubit/filters_state.dart';
import 'package:flutter_fundamentals/cubits/meals_cubit/meals_cubit.dart';
import 'package:flutter_fundamentals/cubits/meals_cubit/meals_state.dart';
import 'package:flutter_fundamentals/screens/meals.dart';

class MealsTab extends StatelessWidget {
  const MealsTab({super.key, required this.categoryId});
  final String? categoryId;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<FiltersCubit, FiltersState>(
      builder: (context, activeFilters) {
        final currentMap = activeFilters.filters;

        return BlocBuilder<MealsCubit, MealsState>(
          builder: (context, mealsState) {
            if (mealsState is MealsLoading) {
              return const Center(child: CircularProgressIndicator());
            }
            if (mealsState is MealsError) {
              return Center(child: Text(mealsState.message));
            }
            if (mealsState is MealsInitial) {
              context.read<MealsCubit>().loadMeals();
              return const Center(child: CircularProgressIndicator());
            }
            if (mealsState is MealsLoaded) {
              final allMeals = mealsState.meals;
              final filteredMeals = allMeals.where((meal) {
                if (categoryId != null &&
                    !meal.categories.contains(categoryId)) {
                  return false;
                }
                if (currentMap[Filter.glutenFree]! && !meal.isGlutenFree) {
                  return false;
                }
                if (currentMap[Filter.lactoseFree]! && !meal.isLactoseFree) {
                  return false;
                }
                if (currentMap[Filter.vegetarian]! && !meal.isVegetarian) {
                  return false;
                }
                if (currentMap[Filter.vegan]! && !meal.isVegan) {
                  return false;
                }
                return true;
              }).toList();

              return MealsScreen(meals: filteredMeals);
            }
            return const Center(child: Text('No data availible'));
          },
        );
      },
    );
  }
}
