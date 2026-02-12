import 'package:flutter/material.dart';
import 'package:flutter_fundamentals/models/book.dart';
import 'package:flutter_fundamentals/widgets/book/book_card.dart';

class BookGrid extends StatelessWidget {
  const BookGrid({
    super.key,
    required this.books,
    this.isLibraryScreen = false,
  });

  final List<Book> books;
  final bool isLibraryScreen;


  @override
  Widget build(BuildContext context) {
    if (books.isEmpty) {
      return Center(
        child: Text(
          'Nothing to see here... for now',
          style: Theme.of(context).textTheme.bodyLarge?.copyWith(
            color: Theme.of(
              context,
            ).colorScheme.primary.withValues(alpha: 0.8),
          ),
        ),
      );
    }

    return GridView.builder(
      padding: const EdgeInsets.all(16),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: 0.7,
        crossAxisSpacing: 16,
        mainAxisSpacing: 16,
      ),
      itemCount: books.length,
      itemBuilder: (context, index) {
        final book = books[index];
        return BookCard(
          book: book,
          isLibraryScreen: isLibraryScreen,
        );
      },
    );
  }
}
