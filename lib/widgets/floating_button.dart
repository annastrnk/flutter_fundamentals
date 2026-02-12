import 'package:flutter/material.dart';
import 'package:flutter_fundamentals/providers/book_library_provider.dart';
import 'package:flutter_fundamentals/widgets/book/new_book.dart';
import 'package:provider/provider.dart';

class FloatingButton extends StatelessWidget {
  const FloatingButton({super.key});

  void _openAddBookOverlay(BuildContext context) {
    showModalBottomSheet(
      isScrollControlled: true,
      context: context,
      builder: (ctx) => NewBook(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<BookLibraryProvider>(
      builder: (context, library, chlild) {
        if (library.selectedIndex != 0) {
          return const SizedBox.shrink();
        }
        return FloatingActionButton(
          backgroundColor: Theme.of(context).primaryColor,
          onPressed: () => _openAddBookOverlay(context),
          child: Icon(
            Icons.add,
            color: Theme.of(context).scaffoldBackgroundColor,
          ),
        );
      },
    );
  }
}
