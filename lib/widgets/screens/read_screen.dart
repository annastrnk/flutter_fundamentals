import 'package:flutter/material.dart';
import 'package:flutter_fundamentals/providers/book_library_provider.dart';
import 'package:flutter_fundamentals/widgets/book/book_grid.dart';
import 'package:provider/provider.dart';

class ReadScreen extends StatelessWidget {
  const ReadScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<BookLibraryProvider>(
      builder: (context, library, child) {
        return BookGrid(books: library.readBooks);
      },
    );
  }
}
