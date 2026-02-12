import 'package:flutter_fundamentals/data/mock_data.dart';
import 'package:flutter_fundamentals/logger_mixin.dart';
import 'package:flutter_fundamentals/models/book.dart';

class Catalog with LoggerMixin {
  final List<Book> _books;
  final Map<String, List<Book>> _byTag;
  final Set<String> _allTags;

  Catalog() : _books = [], _byTag = {}, _allTags = {};
  Catalog.withInitialData() : _books = [], _byTag = {}, _allTags = {} {
    for (var book in getInitialBooks()) {
      addBook(book);
    }
  }

  void addBook(Book book) {
    _books.add(book);
    log('Added : ${book.summary}');

    for (final tag in book.tags) {
      _allTags.add(tag);
      final booksForTag = _byTag[tag] ??= [];
      booksForTag.add(book);
    }
  }

  void removeBook(Book book) {
    _books.remove(book);
    log('Removed : ${book.summary}');

    for (final tag in book.tags) {
      _byTag[tag]?.remove(book);
      if (_byTag[tag]?.isEmpty ?? false) {
        _byTag.remove(tag);
        _allTags.remove(tag);
      }
    }
  }

  List<Book> get allBooks => List.unmodifiable(_books);
  List<Book> getBooksByTag(String tag) {
    return _byTag[tag] ?? [];
  }

  List<String> get uniqueTags => _allTags.toList();
  List<Book> get readBooks => _books.where((book) => book.isRead).toList();

  List<Book> get userLibrary =>
      _books.where((book) => book.isInLibrary).toList();

  bool Function(Book) tagFilter(String tag) {
    final normalized = tag.trim().toLowerCase();

    return (book) => book.hasTag(normalized);
  }
}
