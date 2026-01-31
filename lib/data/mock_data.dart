import '../models/book.dart';


List<Book> getInitialBooks() {
  return [
    Book(
      author: 'George Orwell',
      title: '1984',
      pages: 328,
      description:
          'A masterpiece of dystopian fiction, "1984" presents a chilling vision of a totalitarian future. '
          'The story follows Winston Smith, a low-ranking member of the "Party," who begins to secretly rebel against '
          'the all-seeing Big Brother. In a world where thoughtcrime is death and history is constantly rewritten, '
          'Orwell explores themes of surveillance, censorship, and the ultimate sacrifice of personal freedom.',
      imageUrl: 'assets/images/1984.webp',
      tags: {'Dystopia', 'Classic', 'Political'},
    ),

    Book(
      author: 'J. K. Rowling',
      title: 'Harry Potter and the Philosopher’s Stone',
      pages: 223,
      description:
          'The journey begins when an orphaned boy discovers on his eleventh birthday that he is the son of two powerful wizards. '
          'Invited to attend Hogwarts School of Witchcraft and Wizardry, Harry enters a world of magic, friendship, and danger. '
          'Alongside his new friends Ron and Hermione, he must protect the legendary Philosopher’s Stone from dark forces seeking immortality.',
      imageUrl: 'assets/images/harry_potter.jpg',
      tags: {'Fantasy', 'Adventure', 'Magic'},
    ),

    Book(
      author: 'Vsevolod Nestaiko',
      title: 'Toreadors from Vasiukivka',
      pages: 320,
      description:
          'A classic of Ukrainian children\'s literature, this novel tells the hilarious and heartwarming adventures of two best friends, '
          'Pavlo and Stepan. Living in the village of Vasiukivka, these young "toreadors" are constantly getting into trouble while trying '
          'to dig a subway under their village, build an underwater vessel, or stage a real bullfight. It is a brilliant celebration of childhood imagination.',
      tags: {'Children', 'Adventure', 'Humor', 'Ukrainian'},
      imageUrl: 'assets/images/toreadors.jpg',
    ),

    Book(
      author: 'Fredrik Backman',
      title: 'A Man Called Ove',
      pages: 337,
      description:
          'Ove is the kind of man who points at people he dislikes as if they were burglars caught outside his bedroom window. '
          'He has staunch principles, strict routines, and a short fuse. People call him "the bitter neighbor from hell." '
          'But behind the cranky exterior there is a story and a sadness. When a chatty young family moves in next door, '
          'an unexpected friendship forms that will change one man\'s life and a community forever.',
      tags: {'Drama', 'Fiction', 'Contemporary'},
      imageUrl: 'assets/images/ove.jpg',
    ),

    Book(
      author: 'Mykola Khvylovy',
      title: 'I am (Romance)',
      pages: 160,
      description:
          'One of the most powerful psychological novellas in Ukrainian literature. It explores the tragic internal '
          'struggle of a revolutionary leader who is forced to choose between his fanatical devotion to the Communist "commune" '
          'and his love for his mother. The story is a profound meditation on the dehumanizing effects of ideology and the '
          'clash between abstract duty and raw humanism.',
      tags: {'Psychology', 'Modernism', 'Tragedy', 'Ukrainian'},
      imageUrl: 'assets/images/romance.jpg',
    ),

    Book(
      author: 'Ivan Nechuy-Levytsky',
      title: 'The Kaidash Family',
      pages: 320,
      description:
          'This realistic masterpiece depicts the daily life of a Ukrainian village family in the late 19th century. '
          'What begins as a story of traditional life quickly turns into a series of endless, often absurdly comic, conflicts '
          'between parents and children, and between brothers and their wives. Through the lens of one family, the author '
          'brilliantly criticizes social egoism and the lack of unity that ruins lives.',
      tags: {'Classic', 'Realism', 'Satire', 'Ukrainian'},
      imageUrl: 'assets/images/kaidash_family.jpg',
    ),
  ];
}
