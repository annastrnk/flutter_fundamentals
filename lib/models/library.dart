import 'package:flutter_fundamentals/data/mock_data.dart';
import 'package:flutter_fundamentals/logger_mixin.dart';
import 'package:flutter_fundamentals/models/book.dart';

class Library with LoggerMixin {

  final List<Book> _books;
  final Map<String, List<Book>> _byTag;
  final Set<String> _allTags;

  Library() : _books = [], _byTag = {}, _allTags = {};
  Library.withInitialData() 
      : _books = [], 
        _byTag = {}, 
        _allTags = {} {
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

List<String> get uniqueTags => _allTags.toList();

  List<Book> readBooks() {
    return _books.where((book) => book.isRead).toList();
  }

  bool Function(Book) tagFilter(String tag) {
    final normalized = tag.trim().toLowerCase();

    return (book) => book.hasTag(normalized);
  }
}
