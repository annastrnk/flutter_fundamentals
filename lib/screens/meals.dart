import 'package:flutter/material.dart';
import 'package:flutter_fundamentals/models/meal.dart';
import 'package:flutter_fundamentals/screens/meal_details.dart';
import 'package:flutter_fundamentals/widgets/meal_item.dart';


class MealsScreen extends StatelessWidget {
  const MealsScreen({
    super.key,
    required this.meals,
  });

  final List<Meal> meals;

  void _selectMeal(BuildContext context, Meal meal) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (ctx) => MealDetailsScreen(meal: meal),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (meals.isEmpty) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
            'Uh oh ... nothing here!',
              style: Theme.of(context).textTheme.headlineLarge!.copyWith(
                    color: Theme.of(context).colorScheme.onSurface,
                  ),
            ),
            const SizedBox(height: 16),
            Text('Start adding some meals or check your settings.',
            textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                    color: Theme.of(context).colorScheme.onSurface.withValues(alpha: .8),
                  ),),
          ],
        ),
      );
    }

    return ListView.builder(
      itemCount: meals.length,
      itemBuilder: (ctx, index) => MealItem(
        meal: meals[index],
        onSelectMeal: (meal) => _selectMeal(context, meal),
      ),
    );
  }
}