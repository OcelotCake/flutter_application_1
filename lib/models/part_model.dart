class Part {
  final String id;
  final String name;
  final double price;

  Part({
    required this.id,
    required this.name,
    required this.price,
  });

  factory Part.fromJson(Map<String, dynamic> json) {
    return Part(
      id: json['id'].toString(),
      name: json['name'] ?? '',
      price: double.tryParse(json['price'].toString()) ?? 0.0,
    );
  }
}
