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
      backgroundColor: Color(0xffE8E8E8),
      child: ListView(
        children: [
          const DrawerHeader(child: Center(child: Text('Book tags', style: TextStyle(fontSize: 26)))),
          ListTile(
            leading: const Icon(Icons.all_inclusive),
            title: const Text('All Tags'),
            selected: selectedTag == null,
            selectedColor: const Color(0xff355834),
            onTap: () => onTapTag('All'),
          ),
          const Divider(),
          ...tags.map(
            (tag) => ListTile(
              leading: const Icon(Icons.tag),
              title: Text(tag),
              selected: tag == selectedTag,
              selectedColor: Color(0xff355834),
              onTap: () => onTapTag(tag),
            ),
          ),
        ],
      ),
    );
  }
}
