import 'package:flutter/material.dart';
import 'package:flutter_fundamentals/extensions/context_extensions.dart';
import 'package:flutter_fundamentals/models/book.dart';
import 'package:flutter_fundamentals/models/catalog.dart';
import 'package:flutter_fundamentals/widgets/app_drawer.dart';
import 'package:flutter_fundamentals/widgets/book/new_book.dart';
import 'package:flutter_fundamentals/widgets/bottom_navigation.dart';
import 'package:flutter_fundamentals/widgets/screens/screen_switcher.dart';


class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final Catalog _catalog = Catalog.withInitialData();

  int _selectedIndex = 0;
  String? _activeTag;

  void _handleTagSelected(String tag) {
    setState(() {
      if (tag == 'All') {
        _activeTag = null;
      } else {
        _activeTag = tag;
      }
    });
    Navigator.pop(context);
  }

  void _addBook(Book book) {
    setState(() {
      _catalog.addBook(book);
    });
  }

  void _addToLibrary(Book book) {
    setState(() {
      book.toggleLibraryStatus();
    });
    context.showMessage(
      message: book.isInLibrary ? 'Added to library' : 'Removed from library',
      onUndo: () => _addToLibrary(book), 
    );
  }

  void _addToRead(Book book) {
    setState(() {
      book.markAsRead();
      Navigator.pop(context);
    });
    context.showMessage(
      message:  book.isRead ? 'Marked as read' : 'Marked as unread',
      onUndo:() => _addToRead(book),
    );
  }

  void _openAddBookOverlay() {
    showModalBottomSheet(
      isScrollControlled: true,
      context: context,
      builder: (ctx) => NewBook(onAddBook: _addBook),
    );
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Library'),
        elevation: 0,
        iconTheme: const IconThemeData(color: Color(0xff355834)),
      ),
      drawer: AppDrawer(
        tags: _catalog.uniqueTags,
        selectedTag: _activeTag,
        onTapTag: _handleTagSelected,
      ),
      floatingActionButton: _selectedIndex == 0
          ? FloatingActionButton(
              backgroundColor: Theme.of(context).primaryColor,
              onPressed: _openAddBookOverlay,
              child: Icon(
                Icons.add,
                color: Theme.of(context).scaffoldBackgroundColor,
              ),
            )
          : null,
      body: Container(
        decoration: BoxDecoration(color: Color(0xffE8E8E8)),
        child: AnimatedSwitcher(
          duration: Duration(milliseconds: 300),
          child: ScreenSwitcher(
            key: ValueKey(_selectedIndex),
            selectedIndex: _selectedIndex, 
            catalog: _catalog, 
            activeTag: _activeTag, 
            onAddToLibrary: _addToLibrary, 
            onMarkAsRead: _addToRead, 
            ),
        ),
      ),
      bottomNavigationBar: BottomNavigation(
        currentIndex: _selectedIndex,
        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
      ),
    );
  }
}
