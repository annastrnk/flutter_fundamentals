import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_fundamentals/cubits/categories_cubit/categories_state.dart';
import 'package:flutter_fundamentals/models/category_meal.dart';
import 'package:flutter/material.dart';

class CategoriesCubit extends Cubit<CategoriesState>{
  CategoriesCubit():super(CategoriesState(categories: []));

  void loadCategories(BuildContext context){
    emit(CategoriesState(categories: [], isLoading: true));

    final primaryColor = const Color.fromARGB(255, 131, 57, 0);
   final data = [
      CategoryMeal(id: 'c1', title: 'Pasta & Comfort Food', color: primaryColor.withValues(alpha: 0.2)),
      CategoryMeal(id: 'c2', title: 'Salads & Starters', color: primaryColor.withValues(alpha: 0.4)),
      CategoryMeal(id: 'c3', title: 'Burgers & Sandwiches', color: primaryColor.withValues(alpha: 0.6)),
      CategoryMeal(id: 'c4', title: 'European Classics', color: primaryColor.withValues(alpha: 0.7)),
      CategoryMeal(id: 'c5', title: 'Asian Fusion', color: primaryColor.withValues(alpha: 0.8)),
      // CategoryMeal(id: 'c6', title: 'Asian Fusion', color: primaryColor.withValues(alpha: 0.9)),
    ];

    emit(CategoriesState(categories: data, isLoading: false));
  }
}