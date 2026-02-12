import 'package:flutter/material.dart';
import 'package:flutter_fundamentals/providers/book_library_provider.dart';
import 'package:provider/provider.dart';

class BottomNavigation extends StatelessWidget {
  const BottomNavigation({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<BookLibraryProvider>(
      builder: (context, library, child) {
        return BottomNavigationBar(
          currentIndex: library.selectedIndex,
          onTap: library.setSelectedIndex,
          type: BottomNavigationBarType.fixed,
          selectedItemColor: Theme.of(context).primaryColor,
          unselectedItemColor: Theme.of(context).dividerColor,
          selectedFontSize: 14,
          unselectedFontSize: 12,
          selectedIconTheme: const IconThemeData(size: 28),
          unselectedIconTheme: const IconThemeData(size: 24),
          items: const [
            BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Catalog'),
            BottomNavigationBarItem(icon: Icon(Icons.book), label: 'Library'),
            BottomNavigationBarItem(
              icon: Icon(Icons.bookmark_add),
              label: 'Read Books',
            ),
          ],
        );
      },
    );
  }
}
