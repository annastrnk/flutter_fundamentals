import 'package:flutter/material.dart';
import 'package:flutter_fundamentals/models/book.dart';
import 'package:flutter_fundamentals/widgets/book/book_grid.dart';

class CatalogScreen extends StatelessWidget {
  const CatalogScreen({
    super.key,
    required this.books,
    required this.addToLibrary,
    required this.markAsRead,
  });

  final List<Book> books;
  final void Function(Book book) addToLibrary;
  final void Function(Book book) markAsRead;

  @override
  Widget build(BuildContext context) {
    return BookGrid(
      books: books,
      onAction: addToLibrary,
      markAsRead: markAsRead,
    );
  }
}
