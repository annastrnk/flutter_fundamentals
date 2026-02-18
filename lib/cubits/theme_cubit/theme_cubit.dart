import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_fundamentals/cubits/theme_cubit/theme_state.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ThemeCubit extends Cubit<ThemeState> {
  ThemeCubit() : super(
    ThemeState(themeMode: ThemeMode.dark, isLoading: true),
  );

  static const _themeKey = 'selected_theme';

  Future<void> loadTheme() async {
    final prefs = await SharedPreferences.getInstance();
    final isDark = prefs.getBool(_themeKey);

    if (isDark != null) {
      emit(
        ThemeState(
          themeMode: isDark ? ThemeMode.dark : ThemeMode.light,
          isLoading: false,
        ),
      );
    } else {
      emit(state.copyWith(isLoading: false));
    }
  }

  void toggleTheme(bool isDark) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_themeKey, isDark);
    emit(
      ThemeState(
        themeMode: isDark ? ThemeMode.dark : ThemeMode.light,
        isLoading: false,
      ),
    );
  }
}
