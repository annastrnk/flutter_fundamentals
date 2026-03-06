import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_fundamentals/cubits/categories_cubit/categories_cubit.dart';
import 'package:flutter_fundamentals/cubits/categories_screen_key_cubit.dart';
import 'package:flutter_fundamentals/cubits/favorites_cubit.dart';
import 'package:flutter_fundamentals/cubits/filrers_cubit/filters_cubit.dart';
import 'package:flutter_fundamentals/cubits/meals_cubit/meals_cubit.dart';
import 'package:flutter_fundamentals/cubits/theme_cubit/theme_cubit.dart';
import 'package:flutter_fundamentals/cubits/theme_cubit/theme_state.dart';
import 'package:flutter_fundamentals/router/app_router.dart';
import 'package:flutter_fundamentals/theme/app_themes.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final themeCubit = ThemeCubit();
  await themeCubit.loadTheme();

  runApp(
    MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => themeCubit),
        BlocProvider(create: (context) => FavoritesCubit()),
        BlocProvider(create: (context) => FiltersCubit()),
        BlocProvider(create: (context) => MealsCubit()),
        BlocProvider(create: (context) => CategoriesCubit()..loadCategories(context)),
        BlocProvider(create: (context) => CategoriesScreenKeyCubit()),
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
        return MaterialApp.router(
          theme: AppThemes.lightTheme,
          darkTheme: AppThemes.darkTheme,
          themeMode: themeMode.themeMode,
          routerConfig: appRouter,
        );
      },
    );
  }
}
