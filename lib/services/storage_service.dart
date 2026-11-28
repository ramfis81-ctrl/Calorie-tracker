import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/user_profile.dart';
import '../models/food_entry.dart';
import '../models/meal_plan.dart';
import '../models/app_mode.dart';
import '../data/product_database.dart';

class StorageService {
  static const _profileKey = 'user_profile';
  static const _entriesKey = 'food_entries';
  static const _mealPlansKey = 'meal_plans';
  static const _modeKey = 'app_mode';
  static const _customModeKey = 'custom_app_mode';
  static const _fridgeProductsKey = 'fridge_products';

  /// Index stored in [_modeKey] that marks "the mode is a user-built custom one".
  static const _customModeIndex = -2;

  final SharedPreferencesAsync _prefs = SharedPreferencesAsync();

  /// Products are deliberately not serialized inside a FoodEntry (they would be
  /// duplicated on every save), so they must be re-attached after loading.
  /// Without this every restored entry reports 0 kcal.
  FoodEntry _rehydrate(Map<String, dynamic> json) {
    final entry = FoodEntry.fromJson(json);
    final product = ProductDatabase.getById(entry.productId);
    if (product != null) entry.attachProduct(product);
    return entry;
  }

  // === User Profile ===
  Future<void> saveProfile(UserProfile profile) async {
    await _prefs.setString(_profileKey, jsonEncode(profile.toJson()));
  }

  Future<UserProfile?> loadProfile() async {
    final str = await _prefs.getString(_profileKey);
    if (str == null) return null;
    return UserProfile.fromJson(jsonDecode(str));
  }

  // === Food Entries ===
  Future<void> saveEntries(List<FoodEntry> entries) async {
    final json = entries.map((e) => e.toJson()).toList();
    await _prefs.setString(_entriesKey, jsonEncode(json));
  }

  Future<List<FoodEntry>> loadEntries() async {
    final str = await _prefs.getString(_entriesKey);
    if (str == null) return [];
    final List<dynamic> json = jsonDecode(str);
    return json.map((e) => _rehydrate(e as Map<String, dynamic>)).toList();
  }

  // === Meal Plans ===
  Future<void> saveMealPlans(List<MealPlan> plans) async {
    final json = plans.map((p) => p.toJson()).toList();
    await _prefs.setString(_mealPlansKey, jsonEncode(json));
  }

  Future<List<MealPlan>> loadMealPlans() async {
    final str = await _prefs.getString(_mealPlansKey);
    if (str == null) return [];
    final List<dynamic> json = jsonDecode(str);
    return json.map((e) => MealPlan(
      id: e['id'],
      name: e['name'] ?? '',
      description: e['description'] ?? '',
      meals: (e['meals'] as List)
          .map((m) => _rehydrate(m as Map<String, dynamic>))
          .toList(),
      date: DateTime.parse(e['date']),
    )).toList();
  }

  // === App Mode ===
  Future<void> saveAppMode(AppMode mode) async {
    // A custom mode carries user-entered targets that no preset holds,
    // so it is stored as JSON rather than as an index into AppMode.allModes.
    if (mode.isCustom) {
      await _prefs.setString(_customModeKey, jsonEncode(mode.toJson()));
      await _prefs.setInt(_modeKey, _customModeIndex);
      return;
    }
    final modeIndex = AppMode.allModes.indexWhere((m) => m.id == mode.id);
    await _prefs.setInt(_modeKey, modeIndex >= 0 ? modeIndex : 0);
  }

  Future<AppMode> loadAppMode() async {
    final index = await _prefs.getInt(_modeKey);
    if (index == _customModeIndex) {
      final str = await _prefs.getString(_customModeKey);
      if (str != null) {
        try {
          return AppMode.fromJson(jsonDecode(str));
        } catch (_) {
          return AppMode.custom;
        }
      }
      return AppMode.custom;
    }
    if (index == null || index < 0 || index >= AppMode.allModes.length) {
      return AppMode.simpleTracking;
    }
    return AppMode.allModes[index];
  }

  // === Fridge Products ===
  Future<void> saveFridgeProducts(List<String> productIds) async {
    await _prefs.setStringList(_fridgeProductsKey, productIds);
  }

  Future<List<String>> loadFridgeProductIds() async {
    return await _prefs.getStringList(_fridgeProductsKey) ?? [];
  }
}
