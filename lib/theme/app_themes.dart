import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppThemes {
   static final kDarkPanelColor = ColorScheme.fromSeed(
    brightness: Brightness.dark,
    seedColor: const Color.fromARGB(255, 131, 57, 0),
  );
   static final kLightPanelColor = ColorScheme.fromSeed(
    brightness: Brightness.light,
    seedColor: const Color.fromARGB(255, 199, 163, 135),
  );

  static final darkTheme = ThemeData(
    brightness: Brightness.dark,
    colorScheme: kDarkPanelColor,
    textTheme: GoogleFonts.latoTextTheme(ThemeData.dark().textTheme).copyWith(
      titleMedium:  TextStyle(
        fontSize: 28,
        fontWeight: FontWeight.bold,
        color: kDarkPanelColor.onSurface,
      ),
      bodyMedium: TextStyle(
        fontSize: 16,
        color: kDarkPanelColor.onSurfaceVariant
      )
        
    
    ),
    bottomNavigationBarTheme: BottomNavigationBarThemeData(
      backgroundColor: kDarkPanelColor.surfaceContainer,
    ),
    appBarTheme: AppBarTheme(backgroundColor: kDarkPanelColor.surfaceContainer),

  );

  static final lightTheme = ThemeData(
    brightness: Brightness.light,
    colorScheme: kLightPanelColor,
     textTheme: GoogleFonts.latoTextTheme(ThemeData.dark().textTheme).copyWith(
      titleMedium:  TextStyle(
        fontSize: 28,
        fontWeight: FontWeight.bold,
        color: kLightPanelColor.onSurface,
      ),
      bodyMedium: TextStyle(
        fontSize: 16,
        color: kLightPanelColor.onSurfaceVariant
      )
    ),
    bottomNavigationBarTheme: BottomNavigationBarThemeData(
      backgroundColor: kLightPanelColor.surfaceContainerHigh,
    ),
    appBarTheme: AppBarTheme(
      backgroundColor: kLightPanelColor.surfaceContainer,
    ),
  );
}
