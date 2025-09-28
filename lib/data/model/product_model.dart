class ProductModel {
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
