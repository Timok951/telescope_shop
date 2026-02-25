class CartItem {
  final String productId;
  final int quantity;

  CartItem({required this.productId, required this.quantity});

  Map<String, dynamic> toMap() => {
        'productId': productId,
        'quantity': quantity,
      };

  factory CartItem.fromMap(Map<String, dynamic> map) {
    return CartItem(
      productId: map['productId'],
      quantity: map['quantity'] ?? 1,
    );
  }
}

