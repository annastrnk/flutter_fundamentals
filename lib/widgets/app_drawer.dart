import 'package:flutter/material.dart';
import 'package:flutter_fundamentals/providers/book_library_provider.dart';
import 'package:provider/provider.dart';

class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: Consumer<BookLibraryProvider>(
        child:DrawerHeader(
                child: Center(
                  child: Text(
                    'Book tags',
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                ),
              ) ,
        builder: (context, library, staticChild) {
          return ListView(
            children: [
              staticChild!,
              ListTile(
                leading: const Icon(Icons.all_inclusive),
                title: Text(
                  'All Tags',
                  style: TextStyle(
                    fontWeight: library.activeTag == null
                        ? FontWeight.bold
                        : FontWeight.normal,
                    fontSize: Theme.of(context).textTheme.bodyMedium?.fontSize,
                  ),
                ),
                selected: library.activeTag == null,
                selectedColor: Theme.of(context).colorScheme.primary,
                onTap: () {
                  library.handleTagSelected('All');
                  Navigator.pop(context);
                },
              ),
              const Divider(),
              ...library.uniqueTags.map(
                (tag) => ListTile(
                  leading: const Icon(Icons.tag),
                  title: Text(
                    tag,
                    style: TextStyle(
                      fontWeight: tag == library.activeTag
                          ? FontWeight.bold
                          : FontWeight.normal,
                    ),
                  ),
                  selected: tag == library.activeTag,
                  onTap: () {
                    library.handleTagSelected(tag);
                    Navigator.pop(context);
                  },
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
