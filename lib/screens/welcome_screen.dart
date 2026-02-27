import 'package:flutter/material.dart';
import 'package:flutter_fundamentals/router/app_router.dart';
import 'package:flutter_fundamentals/widgets/action_button.dart';
import 'package:flutter_fundamentals/widgets/info_section.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(vertical: 60, horizontal: 20),
            child: Column(
              children: [
                const Icon(
                  Icons.restaurant_menu,
                  size: 80,
                  color: Colors.orange,
                ),
                const SizedBox(height: 20),
                ShaderMask(
                  blendMode: BlendMode
                      .srcIn,
                  shaderCallback: (bounds) =>
                      const LinearGradient(
                        colors: [Color(0xFFf9572a), Color(0xFFffc905)],
                        stops: [0.0, 1.0],
                        begin: Alignment.centerLeft,
                        end: Alignment.centerRight,
                      ).createShader(
                        Rect.fromLTWH(0, 0, bounds.width, bounds.height),
                      ),
                  child: Text(
                    'NextLevel Food for NextLevel Foodies',
                    textAlign: TextAlign.center,
                    style: GoogleFonts.quicksand(
                      fontSize: 34,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                const SizedBox(height: 40),
                ActionButton(
                  onTapExplore: (){
                    context.go(AppPages.meals.path);
                  }, 
                  text: 'Explore Meals'
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(30.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                InfoSection(
                  title: 'How it works',
                  text:
                      'NextLevel Food is a platform for foodies to share their favorite recipes with the world. It\'s a place to discover new dishes, and to connect with other food lovers.\n\nNextLevel Food is a place to discover new dishes, and to connect with other food lovers.',
                ),
                const SizedBox(height: 40),
                InfoSection(
                  title: 'Why NextLevel Food?',
                  text:
                      'NextLevel Food is a platform for foodies to share their favorite recipes with the world. It\'s a place to discover new dishes, and to connect with other food lovers.\n\nNextLevel Food is a place to discover new dishes, and to connect with other food lovers.',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}