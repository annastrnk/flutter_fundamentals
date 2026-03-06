class Meal {
  final String id;
  final String title;
  final String image;
  final String summary;
  final String creator;
  final String instructions;
  final bool isGlutenFree;
  final bool isLactoseFree;
  final bool isVegetarian;
  final bool isVegan;
  final List<String> categories;

  Meal({
    required this.id,
    required this.title,
    required this.image,
    required this.summary,
    required this.creator,
    required this.instructions,
    required this.isGlutenFree,
    required this.isLactoseFree,
    required this.isVegetarian,
    required this.isVegan,
    required this.categories
  });

  factory Meal.fromJson(Map<String, dynamic> json) {
    return Meal(
      id: json['_id'] as String,
      title: json['title'] as String,
      image: json['image'] as String,
      summary: json['summary'] as String,
      creator: json['creator'] as String,
      instructions: json['instructions'] as String,
      isGlutenFree: json['isGlutenFree'] ?? false,
      isLactoseFree: json['isLactoseFree'] ?? false,
      isVegetarian: json['isVegetarian'] ?? false,
      isVegan: json['isVegan'] ?? false,
      categories: List<String>.from(json['categories'] ?? []),
    );
  }

  // String get imageUrl => 
  //   'https://annastarenka-nextjs-demo-users-image.s3.amazonaws.com/$image';
}
