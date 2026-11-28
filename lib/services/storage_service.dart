import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/user_profile.dart';
import '../models/food_entry.dart';
import '../models/meal_plan.dart';
import '../models/app_mode.dart';

class StorageService {
  static const _profileKey = 'user_profile';
  static const _entriesKey = 'food_entries';
  static const _mealPlansKey = 'meal_plans';
  static const _modeKey = 'app_mode';
  static const _fridgeProductsKey = 'fridge_products';

  final SharedPreferencesAsync _prefs = SharedPreferencesAsync();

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
    return json.map((e) => FoodEntry.fromJson(e)).toList();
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
      meals: (e['meals'] as List).map((m) => FoodEntry.fromJson(m)).toList(),
      date: DateTime.parse(e['date']),
    )).toList();
  }

  // === App Mode ===
  Future<void> saveAppMode(AppMode mode) async {
    final modeIndex = AppMode.allModes.indexWhere((m) => m.id == mode.id);
    await _prefs.setInt(_modeKey, modeIndex >= 0 ? modeIndex : AppMode.allModes.length - 1);
  }

  Future<AppMode> loadAppMode() async {
    final index = await _prefs.getInt(_modeKey);
    if (index == null) return AppMode.simpleTracking;
    if (index < AppMode.allModes.length) return AppMode.allModes[index];
    return AppMode.simpleTracking;
  }

  // === Fridge Products ===
  Future<void> saveFridgeProducts(List<String> productIds) async {
    await _prefs.setStringList(_fridgeProductsKey, productIds);
  }

  Future<List<String>> loadFridgeProductIds() async {
    return await _prefs.getStringList(_fridgeProductsKey) ?? [];
  }
}
