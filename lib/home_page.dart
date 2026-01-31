import 'package:flutter/material.dart';
import 'package:flutter_fundamentals/app_drawer.dart';
import 'package:flutter_fundamentals/bottom_navigation.dart';
import 'package:flutter_fundamentals/catalog_screen.dart';
import 'package:flutter_fundamentals/library_screen.dart';
import 'package:flutter_fundamentals/models/library.dart';
import 'package:flutter_fundamentals/read_screen.dart';

// Todo 1 Do I need to somehow split the file and put something into separate widgets/components/auxiliary files?
// Todo 2 Add logic to floatingactionbutton

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final Library _library = Library.withInitialData();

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

  Widget _buildCurrentScreen() {
    switch (_selectedIndex) {
      case 0:
        return CatalogScreen(
          books: _activeTag == null
              ? _library.allBooks
              : _library.allBooks
                    .where((b) => b.tags.contains(_activeTag))
                    .toList(),
        );
      case 1:
        return const LibraryScreen(
          // books: _library.userBooks.where((b) => _activeTag == null || b.tags.contains(_activeTag)).toList(),
        );
      case 2:
        return const ReadScreen();
      default:
        return const Center(child: Text('Screen not found'));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Library',style: TextStyle(color: Color(0xff355834), fontWeight: FontWeight.w600),),
        backgroundColor: Color(0xffE8E8E8),
        elevation: 0,
        iconTheme: const IconThemeData(color: Color(0xff355834))
      ),
      drawer: AppDrawer(
        tags: _library.uniqueTags,
        selectedTag: _activeTag,
        onTapTag: _handleTagSelected,
      ),
      floatingActionButton: _selectedIndex == 0
          ? FloatingActionButton(
              backgroundColor: Color(0xff355834),
              onPressed: () => print("add book"),
              child: const Icon(Icons.add, color: Colors.white),
            )
          : null,
      body: Container(
        decoration: BoxDecoration(color: Color(0xffE8E8E8)),
        child: AnimatedSwitcher(
          duration: Duration(milliseconds: 300),
          child: _buildCurrentScreen(),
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
