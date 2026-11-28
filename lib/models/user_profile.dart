class UserProfile {
  String name;
  double heightCm;
  double weightKg;
  int age;
  Gender gender;
  ActivityLevel activityLevel;
  Goal goal;

  // Goal-specific parameters
  double? targetWeightKg;      // for weight loss/gain
  double? weeklyGoalKg;        // weekly change target
  double? proteinPerKg;        // custom protein target

  UserProfile({
    this.name = '',
    required this.heightCm,
    required this.weightKg,
    required this.age,
    this.gender = Gender.male,
    this.activityLevel = ActivityLevel.moderate,
    this.goal = Goal.maintain,
    this.targetWeightKg,
    this.weeklyGoalKg,
    this.proteinPerKg,
  });

  // Mifflin-St Jeor BMR
  double get bmr {
    double base = 10 * weightKg + 6.25 * heightCm - 5 * age;
    return gender == Gender.male ? base + 5 : base - 161;
  }

  // TDEE
  double get tdee => bmr * activityLevel.factor;

  // Daily calorie target based on goal
  double get dailyCalorieTarget {
    switch (goal) {
      case Goal.loseWeightKeepMuscle:
        return tdee - 300; // mild deficit
      case Goal.loseWeight:
        final deficitPerWeek = (weeklyGoalKg ?? 0.5) * 7700;
        return tdee - (deficitPerWeek / 7);
      case Goal.gainMuscle:
        return tdee + 300; // mild surplus
      case Goal.maintain:
      default:
        return tdee;
    }
  }

  // Recommended daily protein (g)
  double get dailyProteinTarget {
    if (proteinPerKg != null) return proteinPerKg! * weightKg;
    switch (goal) {
      case Goal.gainMuscle:
        return 2.0 * weightKg;
      case Goal.loseWeightKeepMuscle:
        return 2.2 * weightKg;
      case Goal.loseWeight:
        return 1.8 * weightKg;
      default:
        return 1.6 * weightKg;
    }
  }

  // Recommended daily fat (g) - 25% of calories / 9
  double get dailyFatTarget => (dailyCalorieTarget * 0.25 / 9);

  // Remaining carbs (g)
  double get dailyCarbsTarget {
    final proteinCals = dailyProteinTarget * 4;
    final fatCals = dailyFatTarget * 9;
    return (dailyCalorieTarget - proteinCals - fatCals) / 4;
  }

  Map<String, dynamic> toJson() => {
    'name': name,
    'heightCm': heightCm,
    'weightKg': weightKg,
    'age': age,
    'gender': gender.name,
    'activityLevel': activityLevel.name,
    'goal': goal.name,
    'targetWeightKg': targetWeightKg,
    'weeklyGoalKg': weeklyGoalKg,
    'proteinPerKg': proteinPerKg,
  };

  factory UserProfile.fromJson(Map<String, dynamic> json) => UserProfile(
    name: json['name'] ?? '',
    heightCm: (json['heightCm'] as num).toDouble(),
    weightKg: (json['weightKg'] as num).toDouble(),
    age: json['age'],
    gender: Gender.values.firstWhere((g) => g.name == json['gender']),
    activityLevel: ActivityLevel.values.firstWhere((a) => a.name == json['activityLevel']),
    goal: Goal.values.firstWhere((g) => g.name == json['goal']),
    targetWeightKg: (json['targetWeightKg'] as num?)?.toDouble(),
    weeklyGoalKg: (json['weeklyGoalKg'] as num?)?.toDouble(),
    proteinPerKg: (json['proteinPerKg'] as num?)?.toDouble(),
  );
}

enum Gender { male, female }

enum ActivityLevel {
  sedentary(1.2),
  light(1.375),
  moderate(1.55),
  active(1.725),
  veryActive(1.9);

  final double factor;
  const ActivityLevel(this.factor);

  String get label {
    switch (this) {
      case ActivityLevel.sedentary: return 'Сидячий';
      case ActivityLevel.light: return 'Лёгкая активность';
      case ActivityLevel.moderate: return 'Умеренная';
      case ActivityLevel.active: return 'Активный';
      case ActivityLevel.veryActive: return 'Очень активный';
    }
  }
}

enum Goal {
  maintain,
  loseWeight,
  loseWeightKeepMuscle,
  gainMuscle;

  String get label {
    switch (this) {
      case Goal.maintain: return 'Поддержание веса';
      case Goal.loseWeight: return 'Похудение';
      case Goal.loseWeightKeepMuscle: return 'Похудение + сохранение мышц';
      case Goal.gainMuscle: return 'Набор мышечной массы';
    }
  }
}
