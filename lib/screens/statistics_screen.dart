import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_fundamentals/cubits/categories_cubit/categories_cubit.dart';
import 'package:flutter_fundamentals/cubits/categories_cubit/categories_state.dart';
import 'package:flutter_fundamentals/cubits/meals_cubit/meals_cubit.dart';
import 'package:flutter_fundamentals/cubits/meals_cubit/meals_state.dart';
import 'package:flutter_fundamentals/widgets/chart_bar.dart';

class StatisticsScreen extends StatefulWidget {
  const StatisticsScreen({super.key});

  @override
  State<StatisticsScreen> createState() => _StatisticsScreenState();
}

class _StatisticsScreenState extends State<StatisticsScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  bool _isLooping = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1500),
    );
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _toggleLoop() {
    setState(() {
      _isLooping = !_isLooping;
      _isLooping ? _controller.repeat(reverse: true) : _controller.forward();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Recipe statistics')),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _toggleLoop,
        label: Text(_isLooping ? "Stop" : "Loop the motion"),
        icon: Icon(_isLooping ? Icons.stop : Icons.play_arrow),
        backgroundColor: Colors.orange,
      ),
      body: BlocBuilder<CategoriesCubit, CategoriesState>(
        builder: (context, categoriesState) {
          return BlocBuilder<MealsCubit, MealsState>(
            builder: (context, mealsState) {
              if (mealsState is MealsLoading ||
                  categoriesState.categories.isEmpty) {
                return const Center(child: CircularProgressIndicator());
              }

              if (mealsState is MealsError) {
                return Center(child: Text(mealsState.message));
              }

              if (mealsState is MealsLoaded) {
                final categories = categoriesState.categories;
                final allMeals = mealsState.meals;
                final Map<String, int> countsMap = {};
                for (var meal in allMeals) {
                  for (var catId in meal.categories) {
                    countsMap[catId] = (countsMap[catId] ?? 0) + 1;
                  }
                }

                return Center(
                  child: SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: categories.map((category) {
                        final int mealsCount = countsMap[category.id] ?? 0;
                        return Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 16.0),
                          child: ChartBar(
                            label: category.title,
                            count: mealsCount,
                            value: (mealsCount / 15).clamp(0.0, 1.0),
                            color: category.color,
                            controller: _controller,
                          ),
                        );
                      }).toList(),
                    ),
                  ),
                );
              }

              return const SizedBox.shrink();
            },
          );
        },
      ),
    );
  }
}
