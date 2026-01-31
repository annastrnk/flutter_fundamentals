import 'package:flutter/material.dart';
import 'package:flutter_fundamentals/book_card.dart';
import 'package:flutter_fundamentals/models/book.dart';

class CatalogScreen extends StatelessWidget {
  const CatalogScreen({super.key, required this.books});

  final List <Book> books;


  @override
  Widget build(BuildContext context) {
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
        return BookCard(book: book); 
      },
    );
  }
  }
