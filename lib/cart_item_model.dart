class CartItemModel {

  final String name;
  final int price;
  final String image;
  final int quantity;

  CartItemModel({
    required this.name,
    required this.price,
    required this.image,
    required this.quantity,
  });

  CartItemModel copyWith({
    String? name,
    int? price,
    String? image,
    int? quantity,
  }) {

    return CartItemModel(
      name: name ?? this.name,
      price: price ?? this.price,
      image: image ?? this.image,
      quantity: quantity ?? this.quantity,
    );
  }
}