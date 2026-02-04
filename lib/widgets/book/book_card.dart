import 'package:flutter/material.dart';
import 'package:flutter_fundamentals/widgets/book/book_details_page.dart';
import 'package:flutter_fundamentals/models/book.dart';

class BookCard extends StatelessWidget {
  const BookCard({
    super.key,
    required this.book,
    this.isLibraryScreen = false,
    required this.onAction,
    required this.markAsRead,
  });

  final Book book;
  final bool isLibraryScreen;
  final void Function(Book book) onAction;
  final void Function(Book book) markAsRead;

  Widget _buildButton() {
    if (book.isRead) {
      return Icon(Icons.stars, color: Color(0xff355834));
    }

    if (isLibraryScreen) {
      return IconButton(
        onPressed: () => onAction(book),
        icon: Icon(Icons.delete),
        color: Color(0xff355834),
      );
    }

    return IconButton(
      onPressed: () => onAction(book),
      icon: Icon(book.isInLibrary ? Icons.favorite : Icons.favorite_outline),
      color: Color(0xff355834),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      child: Stack(
        children: [
          InkWell(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) =>
                      BookDetailsPage(book: book, markAsRead: markAsRead),
                ),
              );
            },
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Container(
                    padding: EdgeInsets.only(top: 8),
                    decoration: BoxDecoration(
                      borderRadius: const BorderRadius.vertical(
                        top: Radius.circular(12),
                      ),
                    ),
                    child: Hero(
                      tag: 'book_icon_${book.title}',
                      child: Image.asset(
                        book.imageUrl,
                        fit: BoxFit.contain,
                        width: double.infinity,
                      ),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        book.title,
                        style: Theme.of(context).textTheme.titleSmall,
                        overflow: TextOverflow.ellipsis,
                      ),
                      Text(
                        book.author,
                        style: Theme.of(context).textTheme.bodySmall
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Positioned(
            top: 5,
            right: 5,
            child: Material(
              color: Colors.transparent,
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.white.withAlpha(200),
                  borderRadius: BorderRadius.circular(15),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withAlpha(30),
                      blurRadius: 4,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: _buildButton(),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
