import 'package:my_jwellery/data/model/product_model.dart';

class CartItemModel {
  final int id;
  final String title;
  final double price;
  final String image;
  int quantity;

  CartItemModel({
    required this.id,
    required this.title,
    required this.price,
    required this.image,
    this.quantity = 1,
  });

  //mapping product to cart item
  factory CartItemModel.fromProduct(ProductModel product, {int quantity = 1}) {
    return CartItemModel(
      id: product.id,
      title: product.title,
      price: product.price,
      image: product.image,
      quantity: quantity,
    );
  }
  factory CartItemModel.fromJson(Map<String, dynamic> json) {
    return CartItemModel(
      id: json['id'],
      title: json['title'],
      price: json['price'],
      image: json['image'],
      quantity: json['quantity'],
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'title': title,
    'price': price,
    'image': image,
    'quantity': quantity,
  };
}
