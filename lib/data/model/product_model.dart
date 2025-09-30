class Rating {
  final double rate;
  final int count;

  Rating({required this.rate, required this.count});

  factory Rating.fromJson(Map<String, dynamic> json) {
    return Rating(
      rate: (json['rate'] as num).toDouble(),
      count: json['count'] as int,
    );
  }
}

class ProductModel {
  final int id;
  final String title;
  final double price;
  final String description;
  final String category;
  final String image;
  final Rating rating;

  ProductModel({
    required this.id,
    required this.title,
    required this.price,
    required this.description,
    required this.category,
    required this.image,
    required this.rating,
  });

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(
      id: json['id'],
      title: json['title'],
      price: (json['price'] as num).toDouble(),
      description: json['description'],
      category: json['category'],
      image: json['image'],
      rating: Rating.fromJson(json['rating']),
    );
  }
}


/*class ProductModel {
  final int? id;
  final String name;
  final String image;
  final String description;
  final double price;
  final double rating;

  ProductModel({
    this.id,
    required this.name,
    required this.image,
    required this.description,
    required this.price,
    required this.rating,
  });
}

final List<ProductModel> sampleProducts = [
  ProductModel(
    id: 1,
    name: "Elegant Necklace",
    image: "assets/img/product1.png",
    description: "A beautiful and elegant necklace for special occasions.",
    price: 79.99,
    rating: 4.5,
  ),
  ProductModel(
    id: 2,
    name: "Diamond Ring",
    image: "assets/img/product3.png",
    description: "A stunning diamond ring that sparkles in the light.",
    price: 299.99,
    rating: 4.8,
  ),
  ProductModel(
    id: 3,
    name: "Gold Bracelet",
    image: "assets/img/product2.png",
    description: "A classic gold bracelet that complements any outfit.",
    price: 149.99,
    rating: 4.3,
  ),
  ProductModel(
    id: 4,
    name: "Pearl Earrings",
    image: "assets/img/product4.png",
    description: "Elegant pearl earrings for a timeless look.",
    price: 89.99,
    rating: 4.6,
  ),
  ProductModel(
    id: 5,
    name: "Elegant Necklace",
    image: "assets/img/product1.png",
    description: "A beautiful and elegant necklace for special occasions.",
    price: 79.99,
    rating: 4.5,
  ),
  ProductModel(
    id: 6,
    name: "Diamond Ring",
    image: "assets/img/product2.png",
    description: "A stunning diamond ring that sparkles in the light.",
    price: 299.99,
    rating: 4.8,
  ),
  ProductModel(
    id: 7,
    name: "Gold Bracelet",
    image: "assets/img/product3.png",
    description: "A classic gold bracelet that complements any outfit.",
    price: 149.99,
    rating: 4.3,
  ),
  ProductModel(
    id: 8,
    name: "Pearl Earrings",
    image: "assets/img/product4.png",
    description: "Elegant pearl earrings for a timeless look.",
    price: 89.99,
    rating: 4.6,
  ),
];
*/