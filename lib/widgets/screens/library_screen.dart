import 'package:flutter/material.dart';
import 'package:flutter_fundamentals/models/book.dart';
import 'package:flutter_fundamentals/widgets/book/book_grid.dart';

class LibraryScreen extends StatelessWidget {
  const LibraryScreen({
    super.key,
    required this.books,
    required this.onToggle,
    required this.markAsRead,
  });

  final List<Book> books;
  final void Function(Book book) onToggle;
  final void Function(Book book) markAsRead;

  @override
  Widget build(BuildContext context) {
    return BookGrid(
      books: books,
      onAction: onToggle,
      markAsRead: markAsRead,
      isLibraryScreen: true,
    );
  }
}
