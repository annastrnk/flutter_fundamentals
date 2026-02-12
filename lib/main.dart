import 'package:flutter/material.dart';
import 'package:flutter_fundamentals/providers/book_library_provider.dart';
import 'package:flutter_fundamentals/widgets/home_page.dart';
import 'package:provider/provider.dart';

var kColorScheme = ColorScheme.fromSeed(seedColor: Color(0xff355834));
void main() {
  runApp(const MyBookApp());
}
class MyBookApp extends StatelessWidget {
  const MyBookApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context)=>BookLibraryProvider(),
      child: MaterialApp(
        title: 'Book Library',
        theme: ThemeData(
          colorScheme: kColorScheme,
          appBarTheme: const AppBarTheme().copyWith(
            backgroundColor: kColorScheme.onPrimaryContainer,
            foregroundColor: kColorScheme.primaryContainer,
          ),
          cardTheme: const CardThemeData().copyWith(
            color: kColorScheme.outlineVariant,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadiusGeometry.circular(12),
            ),
          ),
          textTheme: ThemeData().textTheme.copyWith(
            titleLarge: TextStyle(
              fontWeight: FontWeight.bold,
              color: kColorScheme.primary,
              fontSize: 24,
            ),
            titleMedium: TextStyle(
              fontWeight: FontWeight.bold,
              color: kColorScheme.primary,
              fontSize: 22,
            ),
            titleSmall: TextStyle(
              color: kColorScheme.primary,
              fontWeight: FontWeight.bold,
              fontSize: 14,
            ),
            bodyMedium: TextStyle(color: kColorScheme.secondary, fontSize: 16),
            bodySmall: TextStyle(color: kColorScheme.secondary),
          ),
          listTileTheme: ListTileThemeData(
            iconColor: kColorScheme.secondary,
            textColor: kColorScheme.secondary,
            selectedColor: kColorScheme.primary,
            titleTextStyle: const TextStyle(fontSize: 16),
          ),
          inputDecorationTheme: InputDecorationTheme(
            filled: true,
            fillColor: kColorScheme.surfaceContainerHigh,
            border: UnderlineInputBorder(
              borderRadius: BorderRadius.circular(15),
              borderSide: BorderSide.none,
            ),
          ),
          drawerTheme: const DrawerThemeData().copyWith(
            backgroundColor: kColorScheme.surfaceContainerHigh,
          ),
          bottomNavigationBarTheme: BottomNavigationBarThemeData().copyWith(
            backgroundColor: kColorScheme.surfaceContainerHigh,
          ),
          elevatedButtonTheme: ElevatedButtonThemeData(
            style: ElevatedButton.styleFrom(
              backgroundColor: kColorScheme.primaryContainer,
            ),
          ),
        ),
        home: const HomePage(),
      ),
    );
  }
}
