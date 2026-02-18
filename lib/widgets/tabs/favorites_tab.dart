import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_fundamentals/cubits/favorites_cubit.dart';
import 'package:flutter_fundamentals/models/meal.dart';
import 'package:flutter_fundamentals/screens/meals.dart';


class FavoritesTab extends StatelessWidget {
  const FavoritesTab({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<FavoritesCubit, List<Meal>>(
      builder: (context, favoriteMeals) {
        return MealsScreen(meals: favoriteMeals);
      },
    );
  }
}