import 'package:flutter/material.dart';
import 'package:flutter_fundamentals/models/book.dart';
import 'package:flutter_fundamentals/providers/book_library_provider.dart';
import 'package:flutter_fundamentals/widgets/book/book_tags_input.dart';
import 'package:provider/provider.dart';

class NewBook extends StatefulWidget {
  const NewBook({super.key});

  @override
  State<NewBook> createState() => _NewBookState();
}

class _NewBookState extends State<NewBook> {
  final _formKey = GlobalKey<FormState>();

  String _title = '';
  String _author = '';
  int _pages = 0;
  String _description = '';
  String _imageUrl = '';
  Set<String> _tags = {};

  void _submitForm() {
    if (_formKey.currentState!.validate()) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Adding book')));
      _formKey.currentState!.save();
      if (_tags.isEmpty) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Please add at least one tag')),
        );
        return;
      }

      final newBook = Book(
        author: _author,
        title: _title,
        pages: _pages,
        imageUrl: _imageUrl,
        description: _description,
        tags: _tags,
      );

      Provider.of<BookLibraryProvider>(context, listen: false).addBook(newBook);
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        padding: EdgeInsets.fromLTRB(16, 48, 16, 16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                decoration: InputDecoration(label: Text('Title')),
                maxLength: 15,
                validator: (value) {
                  if (value == null ||
                      value.trim().isEmpty ||
                      value.trim().length < 2) {
                    return 'Please enter a title';
                  }
                  return null;
                },
                onSaved: (newValue) => _title = newValue!.trim(),
              ),
              const SizedBox(height: 16),
              TextFormField(
                decoration: InputDecoration(label: Text('Author')),
                maxLength: 15,
                validator: (value) {
                  if (value == null ||
                      value.trim().isEmpty ||
                      value.trim().length < 5) {
                    return 'Please enter an author';
                  }
                  return null;
                },
                onSaved: (newValue) => _author = newValue!.trim(),
              ),
              const SizedBox(height: 16),
              TextFormField(
                decoration: InputDecoration(label: Text('Pages')),
                keyboardType: TextInputType.number,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter pages';
                  }
                  final pages = int.tryParse(value);
                  if (pages == null || pages <= 0) {
                    return 'Enter valid page number';
                  }
                  return null;
                },
                onSaved: (newValue) => _pages = int.parse(newValue!),
              ),
              const SizedBox(height: 16),
              TextFormField(
                decoration: InputDecoration(
                  label: Text('Image URL (optional)'),
                ),
                validator: (value) {
                  return null;
                },
                onSaved: (newValue) {
                  if (newValue == null || newValue.trim().isEmpty) {
                    _imageUrl = 'assets/images/default_image.png';
                  } else {
                    _imageUrl = newValue.trim();
                  }
                },
              ),
              const SizedBox(height: 16),
              TextFormField(
                decoration: const InputDecoration(label: Text('Description')),
                maxLines: 3,
                validator: (value) {
                  if (value == null ||
                      value.trim().isEmpty ||
                      value.trim().length < 10) {
                    return 'Please enter a description';
                  }
                  return null;
                },
                onSaved: (newValue) => _description = newValue!.trim(),
              ),
              const SizedBox(height: 16),
              BookTagsInput(
                selectedTags: _tags,
                onTagsChanged: (newTags) {
                  setState(() {
                    _tags = newTags;
                  });
                },
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  TextButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    child: const Text('Cancel'),
                  ),
                  ElevatedButton(
                    onPressed: _submitForm,
                    child: const Text('Save Book'),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
