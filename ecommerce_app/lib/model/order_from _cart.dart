// models/order_item_model.dart
class OrderItemModel {
  final int productId;
  final String name;
  final String image;
  final double price;
  final int quantity;

  OrderItemModel({
    required this.productId,
    required this.name,
    required this.image,
    required this.price,
    required this.quantity,
  });

  // បង្កើតចេញពី Map ក្នុង Cart
  factory OrderItemModel.fromCartMap(Map<String, dynamic> map) {
    return OrderItemModel(
      productId: map['id'],
      name: map['name'],
      image: map['image'],
      price: (map['price'] as num).toDouble(), // ការពារ Error រវាង int និង double
      quantity: map['quantity'] ?? 1,
    );
  }
}