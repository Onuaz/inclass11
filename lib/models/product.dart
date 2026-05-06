class Product {
  String? id;
  final String name;
  final double price;
  final String category;
  Product({this.id, required this.name, required this.price, this.category = ''});

  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'price': price,
      'category': category,
      'createdAt': DateTime.now()
    };
  }

  factory Product.fromDoc(Map<String, dynamic> data, String id) {
    return Product(
      id: id,
      name: data['name'] ?? '',
      price: (data['price'] ?? 0).toDouble(),
      category: data['category'] ?? '',
    );
  }
}
