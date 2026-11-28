import 'package:flutter/foundation.dart';
import 'package:uuid/uuid.dart';
import '../models/product.dart';
import '../models/food_entry.dart';
import '../models/user_profile.dart';
import '../models/meal_plan.dart';
import '../models/app_mode.dart';
import '../data/product_database.dart';
import '../services/storage_service.dart';

class NutritionProvider extends ChangeNotifier {
  final StorageService _storage = StorageService();
  final Uuid _uuid = const Uuid();

  UserProfile? _profile;
  List<FoodEntry> _todayEntries = [];
  List<FoodEntry> _allEntries = [];
  List<MealPlan> _mealPlans = [];
  AppMode _currentMode = AppMode.simpleTracking;
  List<String> _fridgeProductIds = [];
  bool _isLoading = true;

  // Getters
  UserProfile? get profile => _profile;
  List<FoodEntry> get todayEntries => _todayEntries;
  List<FoodEntry> get allEntries => _allEntries;
  List<MealPlan> get mealPlans => _mealPlans;
  AppMode get currentMode => _currentMode;
  List<String> get fridgeProductIds => _fridgeProductIds;
  bool get isLoading => _isLoading;
  bool get hasProfile => _profile != null;

  List<Product> get fridgeProducts =>
    _fridgeProductIds.map((id) => ProductDatabase.getById(id)).whereType<Product>().toList();

  // Daily totals
  double get dailyCalories => _todayEntries.fold(0, (s, e) => s + e.calories);
  double get dailyProtein => _todayEntries.fold(0, (s, e) => s + e.protein);
  double get dailyFat => _todayEntries.fold(0, (s, e) => s + e.fat);
  double get dailyCarbs => _todayEntries.fold(0, (s, e) => s + e.carbs);
  double get dailyFiber => _todayEntries.fold(0, (s, e) => s + e.fiber);

  // Target values from profile
  double get targetCalories => _profile?.dailyCalorieTarget ?? 2000;
  double get targetProtein => _profile?.dailyProteinTarget ?? 100;
  double get targetFat => _profile?.dailyFatTarget ?? 55;
  double get targetCarbs => _profile?.dailyCarbsTarget ?? 250;

  // Initialize
  Future<void> init() async {
    _profile = await _storage.loadProfile();
    _allEntries = await _storage.loadEntries();
    _mealPlans = await _storage.loadMealPlans();
    _currentMode = await _storage.loadAppMode();
    _fridgeProductIds = await _storage.loadFridgeProductIds();
    _updateTodayEntries();
    _isLoading = false;
    notifyListeners();
  }

  void _updateTodayEntries() {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    _todayEntries = _allEntries
        .where((e) {
          final ts = e.timestamp;
          final entryDay = DateTime(ts.year, ts.month, ts.day);
          return entryDay == today;
        })
        .toList()
      ..sort((a, b) => b.timestamp.compareTo(a.timestamp));
  }

  // === Profile Management ===
  Future<void> saveProfile(UserProfile profile) async {
    _profile = profile;
    await _storage.saveProfile(profile);
    notifyListeners();
  }

  // === Mode Management ===
  Future<void> setMode(AppMode mode) async {
    _currentMode = mode;
    await _storage.saveAppMode(mode);
    notifyListeners();
  }

  // === Food Entry Management ===
  Future<void> addEntry(FoodEntry entry) async {
    // Attach product data
    final product = ProductDatabase.getById(entry.productId);
    if (product != null) entry.attachProduct(product);

    _allEntries.add(entry);
    _updateTodayEntries();
    await _storage.saveEntries(_allEntries);
    notifyListeners();
  }

  Future<void> removeEntry(String entryId) async {
    _allEntries.removeWhere((e) => e.id == entryId);
    _updateTodayEntries();
    await _storage.saveEntries(_allEntries);
    notifyListeners();
  }

  Future<void> updateEntry(FoodEntry entry) async {
    final idx = _allEntries.indexWhere((e) => e.id == entry.id);
    if (idx >= 0) {
      _allEntries[idx] = entry;
      _updateTodayEntries();
      await _storage.saveEntries(_allEntries);
      notifyListeners();
    }
  }

  // === Meal Plan Management ===
  Future<void> addMealPlan(MealPlan plan) async {
    _mealPlans.add(plan);
    await _storage.saveMealPlans(_mealPlans);
    notifyListeners();
  }

  Future<void> removeMealPlan(String planId) async {
    _mealPlans.removeWhere((p) => p.id == planId);
    await _storage.saveMealPlans(_mealPlans);
    notifyListeners();
  }

  // === Fridge Management ===
  Future<void> addToFridge(String productId) async {
    if (!_fridgeProductIds.contains(productId)) {
      _fridgeProductIds.add(productId);
      await _storage.saveFridgeProducts(_fridgeProductIds);
      notifyListeners();
    }
  }

  Future<void> removeFromFridge(String productId) async {
    _fridgeProductIds.remove(productId);
    await _storage.saveFridgeProducts(_fridgeProductIds);
    notifyListeners();
  }

  Future<void> clearFridge() async {
    _fridgeProductIds.clear();
    await _storage.saveFridgeProducts(_fridgeProductIds);
    notifyListeners();
  }

  Future<void> addMultipleToFridge(List<String> productIds) async {
    for (final id in productIds) {
      if (!_fridgeProductIds.contains(id)) {
        _fridgeProductIds.add(id);
      }
    }
    await _storage.saveFridgeProducts(_fridgeProductIds);
    notifyListeners();
  }

  // === Recipe Suggestions ===
  List<MealPlan> suggestRecipesFromFridge() {
    if (_fridgeProductIds.isEmpty) return [];

    // Simple recipe suggestions based on available ingredients
    final availableIds = _fridgeProductIds.toSet();
    final suggestions = <MealPlan>[];

    // Check if we have ingredients for salad
    final saladIngredients = ['tomato', 'cucumber', 'onion', 'lettuce', 'pepper_bell', 'olive_oil'];
    final hasSalad = saladIngredients.any((i) => availableIds.contains(i));
    if (hasSalad) {
      final saladProducts = saladIngredients
          .map((id) => ProductDatabase.getById(id))
          .whereType<Product>()
          .toList();
      final entries = saladProducts.map((p) => FoodEntry(
        id: _uuid.v4(),
        productId: p.id,
        productName: p.name,
        grams: 50,
        timestamp: DateTime.now(),
        mealType: 'lunch',
        product: p,
      )).toList();
      suggestions.add(MealPlan(
        id: _uuid.v4(),
        name: 'Овощной салат',
        description: 'Салат из свежих овощей с оливковым маслом',
        meals: entries,
        date: DateTime.now(),
      ));
    }

    // Check for omelette ingredients
    if (availableIds.contains('eggs')) {
      final omeletteProducts = <Product>[];
      final eggs = ProductDatabase.getById('eggs');
      if (eggs != null) omeletteProducts.add(eggs);
      if (availableIds.contains('tomato')) {
        final tomato = ProductDatabase.getById('tomato');
        if (tomato != null) omeletteProducts.add(tomato);
      }
      if (omeletteProducts.isNotEmpty) {
        final entries = omeletteProducts.map((p) => FoodEntry(
          id: _uuid.v4(),
          productId: p.id,
          productName: p.name,
          grams: p.id == 'eggs' ? 110 : 50,
          timestamp: DateTime.now(),
          mealType: 'breakfast',
          product: p,
        )).toList();
        suggestions.add(MealPlan(
          id: _uuid.v4(),
          name: 'Омлет с овощами',
          description: 'Белковый завтрак из яиц и овощей',
          meals: entries,
          date: DateTime.now(),
        ));
      }
    }

    // Check for chicken + rice/veggies
    if (availableIds.contains('chicken_breast') || availableIds.contains('chicken_thigh')) {
      final products = <Product>[];
      final chicken = ProductDatabase.getById(
        availableIds.contains('chicken_breast') ? 'chicken_breast' : 'chicken_thigh'
      );
      if (chicken != null) products.add(chicken);
      if (availableIds.contains('rice_brown')) {
        final rice = ProductDatabase.getById('rice_brown');
        if (rice != null) products.add(rice);
      }
      if (availableIds.contains('broccoli')) {
        final broccoli = ProductDatabase.getById('broccoli');
        if (broccoli != null) products.add(broccoli);
      }
      if (products.isNotEmpty) {
        final entries = products.map((p) => FoodEntry(
          id: _uuid.v4(),
          productId: p.id,
          productName: p.name,
          grams: p.id.contains('chicken') ? 200 : 150,
          timestamp: DateTime.now(),
          mealType: 'lunch',
          product: p,
        )).toList();
        suggestions.add(MealPlan(
          id: _uuid.v4(),
          name: 'Курица с рисом и овощами',
          description: 'Сбалансированный обед с высоким содержанием белка',
          meals: entries,
          date: DateTime.now(),
        ));
      }
    }

    return suggestions;
  }

  /// Generate a full day meal plan from fridge products + suggestions
  List<MealPlan> generateDailyMenu() {
    final plans = suggestRecipesFromFridge();
    if (plans.isEmpty) {
      // Default suggestions based on mode
      final mode = _currentMode;
      final defaultPlan = _getDefaultPlan(mode);
      return [defaultPlan];
    }
    return plans;
  }

  MealPlan _getDefaultPlan(AppMode mode) {
    final breakfast = FoodEntry(
      id: _uuid.v4(),
      productId: 'oatmeal',
      productName: 'Овсянка',
      grams: 200,
      timestamp: DateTime.now().subtract(const Duration(hours: 4)),
      mealType: 'breakfast',
      product: ProductDatabase.getById('oatmeal'),
    );
    final lunch = FoodEntry(
      id: _uuid.v4(),
      productId: 'chicken_breast',
      productName: 'Куриная грудка',
      grams: 200,
      timestamp: DateTime.now().subtract(const Duration(hours: 1)),
      mealType: 'lunch',
      product: ProductDatabase.getById('chicken_breast'),
    );
    final lunchRice = FoodEntry(
      id: _uuid.v4(),
      productId: 'rice_brown',
      productName: 'Рис бурый',
      grams: 150,
      timestamp: DateTime.now().subtract(const Duration(hours: 1)),
      mealType: 'lunch',
      product: ProductDatabase.getById('rice_brown'),
    );
    final dinner = FoodEntry(
      id: _uuid.v4(),
      productId: 'salmon',
      productName: 'Лосось',
      grams: 150,
      timestamp: DateTime.now().add(const Duration(hours: 3)),
      mealType: 'dinner',
      product: ProductDatabase.getById('salmon'),
    );
    
    return MealPlan(
      id: _uuid.v4(),
      name: 'Меню на день',
      description: 'Сбалансированное питание на основе выбранного режима',
      meals: [breakfast, lunch, lunchRice, dinner],
      date: DateTime.now(),
    );
  }
}
