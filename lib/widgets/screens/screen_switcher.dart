import 'package:flutter/material.dart';
import 'package:flutter_fundamentals/providers/book_library_provider.dart';
import 'package:flutter_fundamentals/widgets/screens/catalog_screen.dart';
import 'package:flutter_fundamentals/widgets/screens/library_screen.dart';
import 'package:flutter_fundamentals/widgets/screens/read_screen.dart';
import 'package:provider/provider.dart';

class ScreenSwitcher extends StatelessWidget {
  const ScreenSwitcher({super.key});

  @override
  Widget build(BuildContext context) {
    final selectedIndex = Provider.of<BookLibraryProvider>(
      context,
    ).selectedIndex;
    switch (selectedIndex) {
      case 0:
        return const CatalogScreen();
      case 1:
        return const LibraryScreen();
      case 2:
        return const ReadScreen();
      default:
        return const Center(child: Text('Screen not found'));
    }
  }
}
