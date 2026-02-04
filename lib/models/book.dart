class Book {
  Book({
    required String author,
    required String title,
    required int pages,
    required  description,
    required String imageUrl, 
    required Set<String> tags
  }) : assert(pages > 0),
       _title = title,
       _author = author,
       _pages = pages,
       _description = description,
       _imageUrl =imageUrl,
       _tags = tags,
       _isRead = false,
       _isInLibrary = false;

  final String _title;
  final String _author;
  final int _pages;
  final String _description;
  final String _imageUrl;
  bool _isRead;
  bool _isInLibrary;


  final Set<String> _tags;

  factory Book.fromMap(Map<String, dynamic> map){
    return Book(
      author:map['author'] as String,
      title: map['title'] as String,
      pages: map['pages'] as int,
      imageUrl: map['imageUrl'] as String,
      tags: map['tags'] as Set <String>,
      description: map['description'] as String?,
    );
  }

  String get title => _title;
  String get author => _author;
  String get imageUrl => _imageUrl;
  int get pages => _pages;

  String get summary => '$_author - $_title, $_pages';
  String get description => _description;

  bool get isRead => _isRead;
  bool get isInLibrary =>_isInLibrary;
 
  Set<String> get tags => Set.unmodifiable(_tags);


  void markAsRead() => _isRead = true;
  void toggleLibraryStatus() => _isInLibrary = !_isInLibrary; 

  void addTag(String tag) {
    final normalized = tag.trim().toLowerCase();
    if (normalized.isNotEmpty) {
      _tags.add(normalized);
    }
  }

  void removeTag(String tag) => _tags.remove(tag.trim().toLowerCase());
  
  bool hasTag(String tag) =>_tags.contains(tag.trim().toLowerCase());
}
