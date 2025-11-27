class Car {
  final String id;
  final String type;
  final String model;
  final int year;
  final bool automatic;
  final double price;

  Car({
    required this.id,
    required this.type,
    required this.model,
    required this.year,
    required this.automatic,
    required this.price,
  });

  factory Car.fromJson(Map<String, dynamic> json) {
    return Car(
      id: json['id'] ?? '',
      type: json['type'] ?? '',
      model: json['model'] ?? '',
      year: int.tryParse(json['year'].toString()) ?? 0,
      automatic: json['automatic'] == true || json['automatic'] == "true",
      price: double.tryParse(json['price'].toString()) ?? 0.0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "type": type,
      "model": model,
      "year": year,
      "automatic": automatic,
      "price": price,
    };
  }
}
