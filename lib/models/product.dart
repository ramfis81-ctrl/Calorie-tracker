class Product {
  final String id;
  final String name;
  final String category;
  final double caloriesPer100g;
  final double proteinPer100g;
  final double fatPer100g;
  final double carbsPer100g;
  final double fiberPer100g;
  final String? imageAsset;
  final double? servingSize; // typical serving in grams
  final String? servingName; // e.g. "1 шт", "1 стакан"

  Product({
    required this.id,
    required this.name,
    required this.category,
    required this.caloriesPer100g,
    required this.proteinPer100g,
    required this.fatPer100g,
    required this.carbsPer100g,
    this.fiberPer100g = 0,
    this.imageAsset,
    this.servingSize,
    this.servingName,
  });

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'category': category,
    'caloriesPer100g': caloriesPer100g,
    'proteinPer100g': proteinPer100g,
    'fatPer100g': fatPer100g,
    'carbsPer100g': carbsPer100g,
    'fiberPer100g': fiberPer100g,
    'imageAsset': imageAsset,
    'servingSize': servingSize,
    'servingName': servingName,
  };

  factory Product.fromJson(Map<String, dynamic> json) => Product(
    id: json['id'],
    name: json['name'],
    category: json['category'],
    caloriesPer100g: (json['caloriesPer100g'] as num).toDouble(),
    proteinPer100g: (json['proteinPer100g'] as num).toDouble(),
    fatPer100g: (json['fatPer100g'] as num).toDouble(),
    carbsPer100g: (json['carbsPer100g'] as num).toDouble(),
    fiberPer100g: (json['fiberPer100g'] as num?)?.toDouble() ?? 0,
    imageAsset: json['imageAsset'],
    servingSize: (json['servingSize'] as num?)?.toDouble(),
    servingName: json['servingName'],
  );

  /// Calculate nutrients for a given weight in grams
  double caloriesFor(double grams) => (caloriesPer100g * grams / 100).roundToDouble();
  double proteinFor(double grams) => (proteinPer100g * grams / 100).roundToDouble();
  double fatFor(double grams) => (fatPer100g * grams / 100).roundToDouble();
  double carbsFor(double grams) => (carbsPer100g * grams / 100).roundToDouble();
  double fiberFor(double grams) => (fiberPer100g * grams / 100).roundToDouble();
}
