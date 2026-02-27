import 'package:flutter/material.dart';
import 'package:flutter_fundamentals/router/app_router.dart';
import 'package:flutter_fundamentals/widgets/drawer/drawer_header_widget.dart';
import 'package:flutter_fundamentals/widgets/drawer/drawer_item.dart';
import 'package:flutter_fundamentals/widgets/drawer/theme_switch.dart';
import 'package:go_router/go_router.dart';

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
              context.pop();
              context.go(AppPages.meals.path);
            },
          ),
          DrawerItem(
            icon: Icons.settings,
            title: 'Filters',
            onTap: () {
              context.pop();
              context.pushNamed(AppPages.filters.name);
            },
          ),
        ],
      ),
    );
  }
}
