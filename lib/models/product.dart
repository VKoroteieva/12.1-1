class Product {
  final String id;
  final String name;
  final double price;
  final double discountPercent;

  Product(
      {required this.id,
      required this.name,
      required this.price,
      this.discountPercent = 0});

  double get discountedPrice => price * (1 - discountPercent / 100);

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'price': price,
        'discountPercent': discountPercent
      };

  factory Product.fromJson(Map<String, dynamic> json) => Product(
        id: json['id'],
        name: json['name'],
        price: json['price'],
        discountPercent: json['discountPercent'] ?? 0,
      );

  Product copyWith({String? name, double? price, double? discountPercent}) =>
      Product(
        id: id,
        name: name ?? this.name,
        price: price ?? this.price,
        discountPercent: discountPercent ?? this.discountPercent,
      );

  @override
  bool operator ==(Object other) =>
      other is Product && id == other.id && name == other.name;
  @override
  int get hashCode => id.hashCode ^ name.hashCode;
}
