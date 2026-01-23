import 'package:flutter/material.dart';

class NavigationList extends StatelessWidget {
  const NavigationList({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(color: Colors.white),
      child: SizedBox(
        height: 60,
        child: const Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            Icon(Icons.home_filled, size: 30),
            Icon(Icons.play_circle_outline, size: 30),
            Icon(Icons.send_outlined, size: 30),
            Icon(Icons.search_sharp, size: 30),
            Icon(Icons.person_outline, size: 30),
          ],
        ),
      ),
    );
  }
}
