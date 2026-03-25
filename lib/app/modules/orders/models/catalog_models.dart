class Product {
  const Product({
    required this.id,
    required this.name,
    required this.category,
    required this.price,
    required this.swatch,
  });

  final String id;
  final String name;
  final String category;
  final double price;
  final int swatch; 
}

class CartLine {
  CartLine({required this.productId, required this.quantity});

  final String productId;
  final int quantity;

  CartLine copyWith({String? productId, int? quantity}) {
    return CartLine(
      productId: productId ?? this.productId,
      quantity: quantity ?? this.quantity,
    );
  }

  Map<String, dynamic> toJson() => {
        'productId': productId,
        'quantity': quantity,
      };

  static CartLine fromJson(Map<String, dynamic> json) {
    return CartLine(
      productId: json['productId'] as String,
      quantity: (json['quantity'] as num).toInt(),
    );
  }
}
