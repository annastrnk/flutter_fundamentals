import 'dart:io';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_fundamentals/cubits/meals_cubit/meals_state.dart';
import 'package:flutter_fundamentals/services/meals_api.dart';

class MealsCubit extends Cubit<MealsState> {
  final MealsApi api = MealsApi();

  MealsCubit() : super(MealsInitial());

  Future<void> loadMeals() async {
    emit(MealsLoading());
    try {
      final meals = await api.fetchMeals();
      final reversedMeals = meals.reversed.toList();
      emit(MealsLoaded(reversedMeals));
    } catch (e) {
      emit(MealsError(e.toString()));
    }
  }

  Future<void> addMeal({
    required String title,
    required String summary,
    required String instructions,
    required String creatorName,
    required File imageFile,
    required bool isVegan,
    required bool isVegetarian,
    required bool isGlutenFree,
    required bool isLactoseFree,
  }) async {
    emit(MealsLoading());
    try {
      await api.addMeal(
        title: title,
        summary: summary,
        instructions: instructions,
        creatorName: creatorName,
        imageFile: imageFile,
        isVegan: isVegan,
        isVegetarian: isVegetarian,
        isGlutenFree: isGlutenFree,
        isLactoseFree: isLactoseFree,
      );
      await loadMeals();
    } catch (e) {
      emit(MealsError("Could not save meal: $e"));
    }
  }
}
