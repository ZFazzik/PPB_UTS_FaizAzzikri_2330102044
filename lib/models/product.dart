class Product {
  final String id;
  final String name;
  final String image; // asset path or network url
  final String description;
  final double price;

  Product({
    required this.id,
    required this.name,
    required this.image,
    required this.description,
    required this.price,
  });
}
