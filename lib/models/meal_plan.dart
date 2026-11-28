import 'food_entry.dart';

class MealPlan {
  final String id;
  final String name;
  final String description;
  final List<FoodEntry> meals;
  final DateTime date;

  double get totalCalories => meals.fold(0, (sum, m) => sum + m.calories);
  double get totalProtein => meals.fold(0, (sum, m) => sum + m.protein);
  double get totalFat => meals.fold(0, (sum, m) => sum + m.fat);
  double get totalCarbs => meals.fold(0, (sum, m) => sum + m.carbs);
  double get totalFiber => meals.fold(0, (sum, m) => sum + m.fiber);

  MealPlan({
    required this.id,
    required this.name,
    this.description = '',
    required this.meals,
    required this.date,
  });

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'description': description,
    'meals': meals.map((m) => m.toJson()).toList(),
    'date': date.toIso8601String(),
  };
}
