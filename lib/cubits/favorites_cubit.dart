import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_fundamentals/models/meal.dart';


class FavoritesCubit extends Cubit<List<Meal>> {
  FavoritesCubit() : super([]);

  void toggleMealFavoriteStatus(Meal meal) {
    final mealIsFavorite = state.contains(meal);

    if (mealIsFavorite) {
      emit(state.where((m) => m.id != meal.id).toList());
    } else {
      emit([...state, meal]);
    }
  }
}