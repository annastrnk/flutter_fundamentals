import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_fundamentals/cubits/theme_cubit/theme_cubit.dart';
import 'package:flutter_fundamentals/cubits/theme_cubit/theme_state.dart';

class ThemeSwitch extends StatelessWidget {
  const ThemeSwitch({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ThemeCubit, ThemeState>(
      builder: (context, state) {
        final isDark = state.themeMode == ThemeMode.dark;
        return SwitchListTile(
          value: isDark,
          onChanged: (value) => context.read<ThemeCubit>().toggleTheme(value),
          title: Text(
            'Dark Mode',
            style: Theme.of(context).textTheme.titleSmall!.copyWith(
              color: Theme.of(context).colorScheme.onSurface,
              fontSize: 20,
            ),
          ),
          secondary: Icon(
            isDark ? Icons.dark_mode : Icons.light_mode,
            color: Theme.of(context).colorScheme.primary,
          ),
          activeThumbColor: Theme.of(context).colorScheme.primary,
        );
      },
    );
  }
}
