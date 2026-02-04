import 'package:flutter/material.dart';
import 'package:flutter_fundamentals/models/book.dart';
import 'package:flutter_fundamentals/models/catalog.dart';
import 'package:flutter_fundamentals/widgets/screens/catalog_screen.dart';
import 'package:flutter_fundamentals/widgets/screens/library_screen.dart';
import 'package:flutter_fundamentals/widgets/screens/read_screen.dart';

class ScreenSwitcher extends StatelessWidget {
  const ScreenSwitcher({
    super.key,
    required this.selectedIndex,
    required this.catalog,
    required this.activeTag,
    required this.onAddToLibrary,
    required this.onMarkAsRead,
  });

  final int selectedIndex;
  final Catalog catalog;
  final String? activeTag;
  final void Function(Book) onAddToLibrary;
  final void Function(Book) onMarkAsRead;

  List<Book> _getFilteredBooks(List<Book> source) {
    if (activeTag == null) return source;
    return source.where((b) => b.tags.contains(activeTag)).toList();
  }

  @override
  Widget build(BuildContext context) {
    switch (selectedIndex) {
      case 0:
        return CatalogScreen(
          books: _getFilteredBooks(catalog.allBooks),
          addToLibrary: onAddToLibrary,
          markAsRead: onMarkAsRead,
        );
      case 1:
        return LibraryScreen(
          books: _getFilteredBooks(catalog.userLibrary),
          onToggle: onAddToLibrary,
          markAsRead: onMarkAsRead,
        );
      case 2:
        return ReadScreen(
          books: _getFilteredBooks(catalog.readBooks),
          addToRead: onAddToLibrary,
          markAsRead: onMarkAsRead,
        );
        default:
        return const Center(child: Text('Screen not found'));
    }
  }
  }