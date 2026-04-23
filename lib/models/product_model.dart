class ProductModel {
  final String barcode;
  final String name;
  final String brand;
  final double price;
  int quantity;
  final String imageUrl;

  ProductModel({
    required this.barcode,
    required this.name,
    this.brand = '',
    this.price = 0.0,
    this.quantity = 1,
    this.imageUrl = '',
  });

  factory ProductModel.fromOpenFoodFacts(
    Map<String, dynamic> json,
    String barcode,
  ) {
    final product = json['product'] as Map<String, dynamic>? ?? {};
    return ProductModel(
      barcode: barcode,
      name: (product['product_name'] as String?)?.isNotEmpty == true
          ? product['product_name'] as String
          : 'Unknown Product',
      brand: (product['brands'] as String?)?.isNotEmpty == true
          ? product['brands'] as String
          : '',
      price: 0.0, // Price is always entered manually
      quantity: 1,
      imageUrl: (product['image_thumb_url'] as String?) ?? '',
    );
  }

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(
      barcode: json['barcode'] as String? ?? '',
      name: json['name'] as String? ?? 'Unknown Product',
      brand: json['brand'] as String? ?? '',
      price: (json['price'] as num?)?.toDouble() ?? 0.0,
      quantity: (json['quantity'] as num?)?.toInt() ?? 1,
      imageUrl: json['imageUrl'] as String? ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'barcode': barcode,
      'name': name,
      'brand': brand,
      'price': price,
      'quantity': quantity,
      'imageUrl': imageUrl,
    };
  }

  ProductModel copyWith({
    String? barcode,
    String? name,
    String? brand,
    double? price,
    int? quantity,
    String? imageUrl,
  }) {
    return ProductModel(
      barcode: barcode ?? this.barcode,
      name: name ?? this.name,
      brand: brand ?? this.brand,
      price: price ?? this.price,
      quantity: quantity ?? this.quantity,
      imageUrl: imageUrl ?? this.imageUrl,
    );
  }

  double get totalPrice => price * quantity;
}
