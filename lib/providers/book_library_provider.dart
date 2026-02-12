import 'package:flutter/material.dart';
import 'package:flutter_fundamentals/models/book.dart';
import 'package:flutter_fundamentals/models/catalog.dart';

class BookLibraryProvider with ChangeNotifier {
  final Catalog _catalog = Catalog.withInitialData();
  String? _activeTag;
  int _selectedIndex = 0;

  List<Book> get books {
    if (_activeTag == null) {
      return _catalog.allBooks;
    } else {
      return _catalog.getBooksByTag(_activeTag!);
    }
  }

  List<String> get uniqueTags{
    return _catalog.uniqueTags;
  }

  String? get activeTag => _activeTag;

  int get selectedIndex =>_selectedIndex;

  void setSelectedIndex(int index){
    _selectedIndex = index;
    notifyListeners();
  }

  List<Book> getFilteredBooks(List<Book> source) {
    if (activeTag == null) return source;
    return source.where((b) => b.tags.contains(activeTag)).toList();
  }


List<Book> get allBooks => getFilteredBooks(_catalog.allBooks);
List<Book> get libraryBooks => getFilteredBooks(_catalog.userLibrary);
List<Book> get readBooks => getFilteredBooks(_catalog.readBooks);


  void handleTagSelected(String tag) {
    if (tag == 'All') {
      _activeTag = null;
    } else {
      _activeTag = tag;
    }
    notifyListeners();
  }

  void addBook(Book book) {
    _catalog.addBook(book);
    notifyListeners();
  }

  void addToLibrary(Book book) {
    book.toggleLibraryStatus();
    notifyListeners();
  }

  void addToRead(Book book) {
    book.markAsRead();
    notifyListeners();
  }
}
