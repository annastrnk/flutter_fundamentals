import 'package:flutter/material.dart';

class AppDrawer extends StatelessWidget {
  const AppDrawer({
    super.key,
    required this.tags,
    required this.selectedTag,
    required this.onTapTag,
  });

  final List<String> tags;
  final String? selectedTag;
  final Function(String) onTapTag;

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        children: [
          DrawerHeader(
            child: Center(
              child: Text(
                'Book tags',
                style: Theme.of(context).textTheme.titleLarge,
              ),
            ),
          ),
          ListTile(
            leading: const Icon(Icons.all_inclusive),
            title: Text(
              'All Tags',
              style: TextStyle(
                fontWeight: selectedTag == null
                    ? FontWeight.bold
                    : FontWeight.normal,
                fontSize: Theme.of(context).textTheme.bodyMedium?.fontSize,
              ),
            ),
            selected: selectedTag == null,
            selectedColor: Theme.of(context).colorScheme.primary,
            onTap: () => onTapTag('All'),
          ),
          const Divider(),
          ...tags.map(
            (tag) => ListTile(
              leading: const Icon(Icons.tag),
              title: Text(
                tag,
                style: TextStyle(
                  fontWeight: tag == selectedTag
                      ? FontWeight.bold
                      : FontWeight.normal,
                ),
              ),
              selected: tag == selectedTag,
              onTap: () => onTapTag(tag),
            ),
          ),
        ],
      ),
    );
  }
}
