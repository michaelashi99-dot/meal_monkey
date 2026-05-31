class FoodItem {
  final String id;
  final String name;
  final String description;
  final double price;
  final double rating;
  final String imagePath;
  final String category;
  final int reviewCount;

  FoodItem({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.rating,
    required this.imagePath,
    required this.category,
    this.reviewCount = 124,
  });
}
