class Product {
  int id;
  String title;
  String description;
  String image;
  dynamic price;
  String category;
  double rating; // ⭐ NEW

  Product({
    required this.id,
    required this.title,
    required this.description,
    required this.category,
    required this.image,
    required this.price,
    this.rating = 0.0, // ⭐ default
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'] ?? 0,
      title: json['title'] ?? '',
      description: json['description'] ?? '',
      category: json['category'] ?? '',
      image: json['image'] ?? '',
      price: json['price'] ?? 0,
      rating: (json['rating'] ?? 0).toDouble(), // ⭐ parse rating
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'category': category,
      'image': image,
      'price': price,
      'rating': rating, // ⭐ return rating
    };
  }
}
