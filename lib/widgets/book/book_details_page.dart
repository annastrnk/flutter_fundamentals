import 'package:flutter/material.dart';
import 'package:flutter_fundamentals/extensions/context_extensions.dart';
import 'package:flutter_fundamentals/models/book.dart';
import 'package:flutter_fundamentals/providers/book_library_provider.dart';
import 'package:provider/provider.dart';

class BookDetailsPage extends StatelessWidget {
  const BookDetailsPage({super.key, required this.book});

  final Book book;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Padding(
        padding: const EdgeInsets.only(top: 16),
        child: SingleChildScrollView(
          child: Column(
            children: [
              Hero(
                tag: 'book_icon_${book.title}',
                child: Image.asset(
                  book.imageUrl,
                  fit: BoxFit.contain,
                  width: double.infinity,
                  height: 400,
                ),
              ),
              Padding(
                padding: const EdgeInsetsGeometry.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                book.author,
                                style: Theme.of(context).textTheme.titleMedium,
                              ),
                              const SizedBox(height: 10),
                              Text(
                                'Tags: ${book.tags.join(', ')}',
                                style: Theme.of(context).textTheme.bodyMedium
                                    ?.copyWith(
                                      color: Theme.of(
                                        context,
                                      ).colorScheme.onSecondaryFixedVariant,
                                    ),
                              ),
                            ],
                          ),
                        ),
                        ElevatedButton.icon(
                          onPressed: book.isRead
                              ? null
                              : () {
                                  Provider.of<BookLibraryProvider>(
                                    context,
                                    listen: false,
                                  ).addToRead(book);
                                  Navigator.pop(context);
                                  context.showMessage(
                                    message: book.isRead
                                        ? 'Marked as read'
                                        : 'Marked as unread',
                                    onUndo: () =>
                                        Provider.of<BookLibraryProvider>(
                                          context,
                                          listen: false,
                                        ).addToRead(book),
                                        
                                  );
                                },
                          label: Text(
                            book.isRead ? 'Already Read' : 'Mark as Read',
                            style: Theme.of(context).textTheme.labelLarge
                                ?.copyWith(
                                  color: book.isRead
                                      ? Theme.of(context).colorScheme.outline
                                      : null,
                                ),
                          ),
                          icon: Icon(
                            book.isRead ? Icons.check : Icons.auto_stories,
                          ),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: book.isRead
                                ? Theme.of(context).colorScheme.outline
                                : null,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Text(
                      book.description,
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                    const SizedBox(height: 10),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
