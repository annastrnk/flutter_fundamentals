class Book {
  Book({
    required String author,
    required String title,
    required int pages,
    String? description,
  }) : assert(pages > 0),
       _title = title,
       _author = author,
       _pages = pages,
       _description = description,
       _isRead = false;

  final String _title;
  final String _author;
  final int _pages;
  final String? _description;
  bool _isRead;

  final Set<String> _tags = {};

  factory Book.fromMap(Map<String, dynamic> map){
    return Book(
      author:map['author'] as String,
      title: map['title'] as String,
      pages: map['pages'] as int,
      description: map['description'] as String?,
    );
  }

  String get summary => '$_author - $_title, $_pages';
  String get descriptionOrDefault => _description ?? 'No description';
  bool get isRead => _isRead;
 
  Set<String> get tags => Set.unmodifiable(_tags);


  void markAsRead() => _isRead = true;

  void addTag(String tag) {
    final normalized = tag.trim().toLowerCase();
    if (normalized.isNotEmpty) {
      _tags.add(normalized);
    }
  }

  void removeTag(String tag) => _tags.remove(tag.trim().toLowerCase());
  
  bool hasTag(String tag) =>_tags.contains(tag.trim().toLowerCase());
}
