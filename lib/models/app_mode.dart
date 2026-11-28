import 'user_profile.dart';

class AppMode {
  final String id;
  final String name;
  final String description;
  final Goal? goalOverride;
  final double? customCalorieTarget;
  final double? customProteinTarget;
  final double? customFatTarget;
  final double? customCarbsTarget;
  final bool mealPlanningEnabled;
  final bool fridgeScanEnabled;
  final bool storeScanEnabled;
  final bool recipeSuggestionEnabled;

  const AppMode({
    required this.id,
    required this.name,
    required this.description,
    this.goalOverride,
    this.customCalorieTarget,
    this.customProteinTarget,
    this.customFatTarget,
    this.customCarbsTarget,
    this.mealPlanningEnabled = false,
    this.fridgeScanEnabled = false,
    this.storeScanEnabled = false,
    this.recipeSuggestionEnabled = false,
  });

  bool get isCustom => goalOverride == null && customCalorieTarget != null;

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'description': description,
    'goalOverride': goalOverride?.name,
    'customCalorieTarget': customCalorieTarget,
    'customProteinTarget': customProteinTarget,
    'customFatTarget': customFatTarget,
    'customCarbsTarget': customCarbsTarget,
    'mealPlanningEnabled': mealPlanningEnabled,
    'fridgeScanEnabled': fridgeScanEnabled,
    'storeScanEnabled': storeScanEnabled,
    'recipeSuggestionEnabled': recipeSuggestionEnabled,
  };

  factory AppMode.fromJson(Map<String, dynamic> json) => AppMode(
    id: json['id'] ?? 'custom',
    name: json['name'] ?? 'Мой режим',
    description: json['description'] ?? '',
    goalOverride: json['goalOverride'] == null
        ? null
        : Goal.values.firstWhere(
            (g) => g.name == json['goalOverride'],
            orElse: () => Goal.maintain,
          ),
    customCalorieTarget: (json['customCalorieTarget'] as num?)?.toDouble(),
    customProteinTarget: (json['customProteinTarget'] as num?)?.toDouble(),
    customFatTarget: (json['customFatTarget'] as num?)?.toDouble(),
    customCarbsTarget: (json['customCarbsTarget'] as num?)?.toDouble(),
    mealPlanningEnabled: json['mealPlanningEnabled'] ?? false,
    fridgeScanEnabled: json['fridgeScanEnabled'] ?? false,
    storeScanEnabled: json['storeScanEnabled'] ?? false,
    recipeSuggestionEnabled: json['recipeSuggestionEnabled'] ?? false,
  );

  // Preset modes
  static const simpleTracking = AppMode(
    id: 'simple_tracking',
    name: 'Простой подсчёт',
    description: 'Просто фотографируйте продукты и получайте их калорийность',
    mealPlanningEnabled: false,
  );

  static const dailyTracking = AppMode(
    id: 'daily_tracking',
    name: 'Дневной подсчёт',
    description: 'Отслеживайте калории за день, получайте суммарную статистику по БЖУ',
    mealPlanningEnabled: true,
  );

  static const muscleGain = AppMode(
    id: 'muscle_gain',
    name: 'Набор массы',
    description: 'Режим для набора мышечной массы с повышенным белком',
    goalOverride: Goal.gainMuscle,
    mealPlanningEnabled: true,
    recipeSuggestionEnabled: true,
  );

  static const weightLossMuscle = AppMode(
    id: 'weight_loss_muscle',
    name: 'Похудение + мышцы',
    description: 'Режим похудения с сохранением мышечной массы, высокий белок',
    goalOverride: Goal.loseWeightKeepMuscle,
    mealPlanningEnabled: true,
    recipeSuggestionEnabled: true,
  );

  static const custom = AppMode(
    id: 'custom',
    name: 'Конструктор',
    description: 'Настройте всё под себя: калории, БЖУ, функции',
    mealPlanningEnabled: true,
    fridgeScanEnabled: true,
    storeScanEnabled: true,
    recipeSuggestionEnabled: true,
  );

  static const allModes = [
    simpleTracking,
    dailyTracking,
    muscleGain,
    weightLossMuscle,
    custom,
  ];
}
