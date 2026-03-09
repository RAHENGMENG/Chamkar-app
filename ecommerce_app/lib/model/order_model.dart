import 'package:equatable/equatable.dart';

class OrderModel extends Equatable {
  final String id;
  final DateTime date;
  final String status;
  final double totalAmount;
  final String shippingAddress;
  final List<OrderItemModel> items;
  
  // Optional fields
  final String? paymentMethod;
  final String? trackingNumber;
  final String? note;

  const OrderModel({
    required this.id,
    required this.date,
    required this.status,
    required this.totalAmount,
    required this.shippingAddress,
    required this.items,
    this.paymentMethod,
    this.trackingNumber,
    this.note,
  });

  
  OrderModel copyWith({
    String? id,
    DateTime? date,
    String? status,
    double? totalAmount,
    String? shippingAddress,
    List<OrderItemModel>? items,
    String? paymentMethod,
    String? trackingNumber,
    String? note,
  }) {
    return OrderModel(
      id: id ?? this.id,
      date: date ?? this.date,
      status: status ?? this.status,
      totalAmount: totalAmount ?? this.totalAmount,
      shippingAddress: shippingAddress ?? this.shippingAddress,
      items: items ?? this.items,
      paymentMethod: paymentMethod ?? this.paymentMethod,
      trackingNumber: trackingNumber ?? this.trackingNumber,
      note: note ?? this.note,
    );
  }

  factory OrderModel.fromMap(Map<String, dynamic> map) {
    return OrderModel(
      id: map['id'] as String? ?? '',
     
      date: map['date'] != null ? DateTime.parse(map['date'] as String) : DateTime.now(),
      status: map['status'] as String? ?? 'Processing',
      totalAmount: (map['totalAmount'] as num?)?.toDouble() ?? 0.0,
      shippingAddress: map['shippingAddress'] as String? ?? '',
      items: (map['items'] as List<dynamic>?)
              ?.map((item) => OrderItemModel.fromMap(item as Map<String, dynamic>))
              .toList() ?? [],
      paymentMethod: map['paymentMethod'] as String?,
      trackingNumber: map['trackingNumber'] as String?,
      note: map['note'] as String?,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'date': date.toIso8601String(),
      'status': status,
      'totalAmount': totalAmount,
      'shippingAddress': shippingAddress,
      'items': items.map((item) => item.toMap()).toList(),
      if (paymentMethod != null) 'paymentMethod': paymentMethod,
      if (trackingNumber != null) 'trackingNumber': trackingNumber,
      if (note != null) 'note': note,
    };
  }

  @override
  List<Object?> get props => [id, date, status, totalAmount, shippingAddress, items, paymentMethod, trackingNumber, note];
}

class OrderItemModel extends Equatable {
  final String productId;
  final String name;
  final String image;
  final double price;
  final int quantity;
  final double subtotal; // ✅ ប្តូរជា double ដើម្បីកុំឱ្យ Error ពេលបូកសរុប

  const OrderItemModel({
    required this.productId,
    required this.name,
    required this.image,
    required this.price,
    required this.quantity,
    required this.subtotal,
  });

  factory OrderItemModel.fromMap(Map<String, dynamic> map) {
    double p = (map['price'] as num?)?.toDouble() ?? 0.0;
    int q = map['quantity'] as int? ?? 1;
    return OrderItemModel(
      productId: map['productId'] as String? ?? '',
      name: map['name'] as String? ?? 'Unknown Product',
      image: map['image'] as String? ?? '',
      price: p,
      quantity: q,
      // ✅ ប្រសិនបើគ្មាន subtotal ក្នុង Map ទេ យើងគណនាវាភ្លាមៗ (Price * Qty)
      subtotal: (map['subtotal'] as num?)?.toDouble() ?? (p * q),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'productId': productId,
      'name': name,
      'image': image,
      'price': price,
      'quantity': quantity,
      'subtotal': subtotal,
    };
  }

  @override
  List<Object?> get props => [productId, name, image, price, quantity, subtotal];
}