import 'package:flutter_fundamentals/models/category_meal.dart';

class CategoriesState {
  final List<CategoryMeal> categories;
  final bool isLoading;
  
  CategoriesState ({required this.categories, this.isLoading = false});
}