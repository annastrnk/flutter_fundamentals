import 'package:flutter_fundamentals/models/book.dart';
import 'package:flutter_fundamentals/models/library.dart';

void main() {
  print('\n--- START ---');

  final hobbit = Book(author: 'J.R.R. Tolkien', title: 'The Hobbit', pages: 310);

  final orwell = Book(
    author: 'George Orwell',
    title: '1984',
    pages: 328,
    description: 'Dystopian novel',
  );

  final harryPotter = Book(
    author: 'J. K. Rowling',
    title: 'Harry Potter and the Philosopher’s Stone',
    pages: 223,
    description: 'Fantasy novel about a young wizard.',
  );

  final toreadors = Book(
    author: 'Vsevolod Nestaiko',
    title: 'Toreadors from Vasiukivka',
    pages: 320,
    description: 'Ukrainian children\'s adventure novel.',
  );

  final ove = Book(
    author: 'Fredrik Backman',
    title: 'A Man Called Ove',
    pages: 337,
    description: 'A novel about life, loss, and unexpected friendship.',
  );

  final data = {'author': 'Frank Herbert', 'title': 'Dune', 'pages': 412};
  
  // factory
  final bookFromMap = Book.fromMap(data);
  print(bookFromMap.summary);

  // add tags
  hobbit.addTag('Fantasy');
  hobbit.addTag(' classic ');
  hobbit.addTag('fantasy'); 

  orwell.addTag('Dystopia');
  orwell.addTag('classic');

  harryPotter.addTag('fantasy');
  harryPotter.addTag('magic');
  harryPotter.addTag('classic');

  toreadors.addTag('children');
  toreadors.addTag('adventure');
  toreadors.addTag('Ukrainian');

  ove.addTag('drama');
  ove.addTag('fiction');
  ove.addTag('modern');

  print('\n--- BOOK TAGS ---');
  print(hobbit.summary);
  print(hobbit.tags);

  print(orwell.summary);
  print(orwell.tags);

  print('\n--- MARK AS READ ---');
  print('Before: ${hobbit.isRead}');
  hobbit.markAsRead();
  orwell.markAsRead();
  harryPotter.markAsRead();
  print('After: ${hobbit.isRead}');

  final library = Library();

  // add books to library
  library.addBook(hobbit);
  library.addBook(orwell);
  library.addBook(harryPotter);
  library.addBook(toreadors);
  library.addBook(ove);

  print('\n--- ALL BOOKS IN LIBRARY ---');
  for (final book in library.allBooks) {
    print(book.summary);
  }

  library.removeBook(hobbit);

  print('\n--- AFTER REMOVING ONE BOOK ---');
  for (final book in library.allBooks) {
    print(book.summary);
  }
  print('\n--- READ BOKS ---');

  final read = library.readBooks();
  for (final book in read) {
    print(book.summary);
  }

  print('\n--- FILTER BY TAG (CLASSIC) ---');
  final classicFilter = library.tagFilter('Classic');
  final classicBooks = library.allBooks.where(classicFilter).toList();

  for (var book in classicBooks) {
    print(book.summary);
  }

  print('\n--- END ---');
}
