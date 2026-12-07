class Product {
  final int id;
  final String title;
  final String description;
  final String category;
  final double price;
  final double rating;
  final String? brand;
  final String thumbnail;
  final List<String> images;

  const Product({
    required this.id,
    required this.title,
    required this.description,
    required this.category,
    required this.price,
    required this.rating,
    required this.thumbnail,
    required this.images, 
    this.brand,

  });

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(id: json['id'] as int , 
    title: json['title'] as String, 
    description: (json['description'] ?? '') as String, 
    category: (json['category'] ?? '') as String, 
    price: (json['price'] as num).toDouble(), 
    rating: ((json['rating'] ?? 0) as num).toDouble(), 
    brand: json['brand'] as String?,
    thumbnail: (json['thumbnail'] ?? '') as String, 
    images: List<String>.from(json['images'] ?? const []),
    );
  }

}