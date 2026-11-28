import 'product.dart';

class FoodEntry {
  final String id;
  final String productId;
  final String productName;
  final double grams;
  final DateTime timestamp;
  final String mealType; // breakfast, lunch, dinner, snack
  final String? photoPath;
  final double confidence; // ML confidence 0-1

  // Cached values
  double get calories => _product?.caloriesFor(grams) ?? 0;
  double get protein => _product?.proteinFor(grams) ?? 0;
  double get fat => _product?.fatFor(grams) ?? 0;
  double get carbs => _product?.carbsFor(grams) ?? 0;
  double get fiber => _product?.fiberFor(grams) ?? 0;

  Product? _product;
  Product? get product => _product;

  FoodEntry({
    required this.id,
    required this.productId,
    required this.productName,
    required this.grams,
    required this.timestamp,
    required this.mealType,
    this.photoPath,
    this.confidence = 1.0,
    Product? product,
  }) {
    _product = product;
  }

  void attachProduct(Product p) => _product = p;

  Map<String, dynamic> toJson() => {
    'id': id,
    'productId': productId,
    'productName': productName,
    'grams': grams,
    'timestamp': timestamp.toIso8601String(),
    'mealType': mealType,
    'photoPath': photoPath,
    'confidence': confidence,
  };

  factory FoodEntry.fromJson(Map<String, dynamic> json, {Product? product}) => FoodEntry(
    id: json['id'],
    productId: json['productId'],
    productName: json['productName'],
    grams: (json['grams'] as num).toDouble(),
    timestamp: DateTime.parse(json['timestamp']),
    mealType: json['mealType'],
    photoPath: json['photoPath'],
    confidence: (json['confidence'] as num?)?.toDouble() ?? 1.0,
    product: product,
  );
}
