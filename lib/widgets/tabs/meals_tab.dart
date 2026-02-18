import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_fundamentals/cubits/filrers_cubit/filters_cubit.dart';
import 'package:flutter_fundamentals/cubits/filrers_cubit/filters_state.dart';
import 'package:flutter_fundamentals/models/meal.dart';
import 'package:flutter_fundamentals/screens/meals.dart';
import 'package:flutter_fundamentals/services/meals_api.dart';

class MealsTab extends StatelessWidget {
  const MealsTab({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<FiltersCubit, FiltersState>(
      builder: (context, activeFilters) {
        final currentMap = activeFilters.filters;

        return FutureBuilder<List<Meal>>(
          future: MealsApi().fetchMeals(),
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(child: CircularProgressIndicator());
            }
            if (snapshot.hasError) {
              return Center(child: Text('Error'));
            }
            final allMeals = snapshot.data ?? [];
            final filteredMeals = allMeals.where((meal) {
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
          },
        );
      },
    );
  }
}
