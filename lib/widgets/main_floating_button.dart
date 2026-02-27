import 'package:flutter/material.dart';
import 'package:flutter_fundamentals/router/app_router.dart';
import 'package:go_router/go_router.dart';

class MainFloatingButton extends StatelessWidget {
  const MainFloatingButton({super.key});

  @override
  Widget build(BuildContext context) {
    return FloatingActionButton(
      onPressed: () async {
        final result = await context.pushNamed<bool>(AppPages.addMeal.name);

        if (result == true && context.mounted) {
          ScaffoldMessenger.of(context).clearSnackBars();
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Meal added successfully!'),
              duration: Duration(seconds: 2),
            ),
          );
        }
      },
      backgroundColor: Colors.orange,
      foregroundColor: Colors.white,
      child: const Icon(Icons.add),
    );
  }
}
