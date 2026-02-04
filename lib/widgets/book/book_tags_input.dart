import 'package:flutter/material.dart';

class BookTagsInput extends StatefulWidget {
  const BookTagsInput({
    super.key,
    required this.selectedTags,
    required this.onTagsChanged,
  });

  final Set<String> selectedTags;
  final void Function(Set<String>) onTagsChanged;

  @override
  State<BookTagsInput> createState() => _BookTagsInputState();
}

class _BookTagsInputState extends State<BookTagsInput> {
  final List<String> _availableTags = [
    'Fiction',
    'Non-Fiction',
    'Fantasy',
    'Mystery',
    'Romance',
    'Thriller',
    'Biography',
    'History',
    'Science',
    'Self-Help',
  ];

  void _toggleTag(String tag) {
    final newTags = {...widget.selectedTags};
    if (newTags.contains(tag)) {
      newTags.remove(tag);
    } else {
      newTags.add(tag);
    }

    widget.onTagsChanged(newTags);
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const Text('Tags (select at least one)'),
        const SizedBox(height: 16),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: _availableTags.map((tag) {
            final isSelected = widget.selectedTags.contains(tag);
            return FilterChip(
              label: Text(tag),
              selected: isSelected,
              onSelected: (_) => _toggleTag(tag),
            );
          }).toList(),
        ),
      ],
    );
  }
}
