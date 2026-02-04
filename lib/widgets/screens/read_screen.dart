import 'package:flutter/material.dart';
import 'package:flutter_fundamentals/models/book.dart';
import 'package:flutter_fundamentals/widgets/book/book_grid.dart';

class ReadScreen extends StatelessWidget {
  const ReadScreen({
    super.key,
    required this.books,
    required this.addToRead,
    required this.markAsRead,
  });
  final List<Book> books;
  final void Function(Book book) addToRead;
  final void Function(Book book) markAsRead;

  @override
  Widget build(BuildContext context) {
    return BookGrid(books: books, onAction: markAsRead, markAsRead: markAsRead);
  }
}
