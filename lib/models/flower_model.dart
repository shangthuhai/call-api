class Flower {
  final int id;
  final String name;
  final double price;
  final String imageUrl;

  Flower({required this.id, required this.name, required this.price, required this.imageUrl});

  factory Flower.fromJson(Map<String, dynamic> json) {
    return Flower(
      id: json['id'],
      name: json['name'],
      price: (json['price'] as num).toDouble(),
      imageUrl: json['image_url'],
    );
  }
}