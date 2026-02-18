import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_fundamentals/cubits/nav_cubit.dart';
import 'package:flutter_fundamentals/screens/filters.dart';
import 'package:flutter_fundamentals/widgets/drawer/drawer_header_widget.dart';
import 'package:flutter_fundamentals/widgets/drawer/drawer_item.dart';
import 'package:flutter_fundamentals/widgets/drawer/theme_switch.dart';

class MainDrawer extends StatelessWidget {
  const MainDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: Column(
        children: [
          const DrawerHeaderWidget(),
          ThemeSwitch(),
          DrawerItem(
            icon: Icons.restaurant,
            title: 'Meals',
            onTap: () {
              Navigator.of(context).pop();
              context.read<NavCubit>().updateIndex(1);
            },
          ),
          DrawerItem(
            icon: Icons.settings,
            title: 'Filters',
            onTap: () {
              Navigator.of(context).pop();
              Navigator.of(context).push(
                MaterialPageRoute(builder: (ctx) => const FiltersScreen()),
              );
            },
          ),
        ],
      ),
    );
  }
}
