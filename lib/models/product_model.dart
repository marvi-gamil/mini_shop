class Product {
  final int id;
  final String title;
  final double price;
  final String image;
  final double rating;
  final String description;
  final int reviews;

  Product({
    required this.id,
    required this.title,
    required this.price,
    required this.image,
    required this.rating,
    required this.description,
    this.reviews = 0,
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'],
      title: json['title'],
      price: (json['price'] as num).toDouble(),
      image: json['image'],
      rating: (json['rating']['rate'] as num).toDouble(),
      description: json['description'],
      reviews: json['rating']['count'] ?? 0,
    );
  }
}
