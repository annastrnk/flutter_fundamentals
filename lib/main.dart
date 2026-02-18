import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_fundamentals/cubits/favorites_cubit.dart';
import 'package:flutter_fundamentals/cubits/filrers_cubit/filters_cubit.dart';
import 'package:flutter_fundamentals/cubits/nav_cubit.dart';
import 'package:flutter_fundamentals/cubits/theme_cubit/theme_cubit.dart';
import 'package:flutter_fundamentals/cubits/theme_cubit/theme_state.dart';
import 'package:flutter_fundamentals/services/meals_api.dart';
import 'package:flutter_fundamentals/theme/app_themes.dart';
import 'package:flutter_fundamentals/screens/tabs.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final themeCubit = ThemeCubit();
  await themeCubit.loadTheme();

  MealsApi().fetchAndLogFirstMeal();

  runApp(
    MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => themeCubit),
        BlocProvider(create: (context) => FavoritesCubit()),
        BlocProvider(create: (context) => NavCubit()),
        BlocProvider(create: (context) => FiltersCubit()),
      ],
      child: const MeaslsApp(),
    ),
  );
}

class MeaslsApp extends StatelessWidget {
  const MeaslsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ThemeCubit, ThemeState>(
      builder: (context, themeMode) {
        if (themeMode.isLoading) {
          return const MaterialApp(
            home: Scaffold(
              body: Center(
                child: CircularProgressIndicator(),
              )
            ),
          );
        }
        return MaterialApp(
          theme: AppThemes.lightTheme,
          darkTheme: AppThemes.darkTheme,
          themeMode: themeMode.themeMode,
          home: const TabsScreen(),
        );
      },
    );
  }
}
