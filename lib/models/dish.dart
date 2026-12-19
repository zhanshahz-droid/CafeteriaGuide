class Dish {
  String id;
  String name;
  String stall;
  double price;
  String category;
  String description;

  Dish({
    required this.id,
    required this.name,
    required this.stall,
    required this.price,
    required this.category,
    required this.description,
  });

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'stall': stall,
    'price': price,
    'category': category,
    'description': description,
  };

  factory Dish.fromJson(Map<String, dynamic> json) => Dish(
    id: json['id'],
    name: json['name'],
    stall: json['stall'],
    // Following Week 8 best practices: safe casting to double
    price: (json['price'] as num).toDouble(), 
    category: json['category'],
    description: json['description'],
  );
}
