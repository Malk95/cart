class Product {
  const Product({
    required this.id,
    required this.name,
    required this.image,
    required this.detail,
    required this.price,
  });

  final int id;
  final String name;
  final String image;
  final String detail;
  final double price;

  String get priceText => '\$${price.toStringAsFixed(2)}';

  @override
  bool operator ==(Object other) => other is Product && other.id == id;

  @override
  int get hashCode => id.hashCode;
}
