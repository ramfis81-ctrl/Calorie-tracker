import '../models/product.dart';

class ProductDatabase {
  static final List<Product> _products = [
    // === ХЛЕБ И ВЫПЕЧКА ===
    Product(id: 'bread_white', name: 'Хлеб белый', category: 'Хлеб и выпечка',
      caloriesPer100g: 265, proteinPer100g: 7.6, fatPer100g: 3.0, carbsPer100g: 49.0, fiberPer100g: 2.8,
      servingSize: 30, servingName: '1 кусок'),
    Product(id: 'bread_rye', name: 'Хлеб ржаной', category: 'Хлеб и выпечка',
      caloriesPer100g: 165, proteinPer100g: 6.6, fatPer100g: 1.2, carbsPer100g: 34.0, fiberPer100g: 8.0,
      servingSize: 35, servingName: '1 кусок'),
    Product(id: 'bread_whole_grain', name: 'Хлеб цельнозерновой', category: 'Хлеб и выпечка',
      caloriesPer100g: 247, proteinPer100g: 12.0, fatPer100g: 3.5, carbsPer100g: 41.0, fiberPer100g: 7.0,
      servingSize: 30, servingName: '1 кусок'),
    Product(id: 'croissant', name: 'Круассан', category: 'Хлеб и выпечка',
      caloriesPer100g: 406, proteinPer100g: 8.2, fatPer100g: 21.0, carbsPer100g: 47.0, fiberPer100g: 2.0,
      servingSize: 60, servingName: '1 шт'),

    // === МОЛОЧНЫЕ ПРОДУКТЫ ===
    Product(id: 'milk', name: 'Молоко 3.2%', category: 'Молочные продукты',
      caloriesPer100g: 60, proteinPer100g: 3.0, fatPer100g: 3.2, carbsPer100g: 4.7, fiberPer100g: 0,
      servingSize: 250, servingName: '1 стакан'),
    Product(id: 'milk_skim', name: 'Молоко обезжиренное', category: 'Молочные продукты',
      caloriesPer100g: 31, proteinPer100g: 3.0, fatPer100g: 0.1, carbsPer100g: 4.7, fiberPer100g: 0,
      servingSize: 250, servingName: '1 стакан'),
    Product(id: 'yogurt_greek', name: 'Йогурт греческий', category: 'Молочные продукты',
      caloriesPer100g: 97, proteinPer100g: 9.0, fatPer100g: 5.0, carbsPer100g: 3.6, fiberPer100g: 0,
      servingSize: 150, servingName: '1 упаковка'),
    Product(id: 'cheese_cheddar', name: 'Сыр Чеддер', category: 'Молочные продукты',
      caloriesPer100g: 403, proteinPer100g: 25.0, fatPer100g: 33.0, carbsPer100g: 1.3, fiberPer100g: 0,
      servingSize: 30, servingName: '1 ломтик'),
    Product(id: 'cheese_mozzarella', name: 'Моцарелла', category: 'Молочные продукты',
      caloriesPer100g: 280, proteinPer100g: 28.0, fatPer100g: 17.0, carbsPer100g: 3.0, fiberPer100g: 0,
      servingSize: 100, servingName: '1 упаковка'),
    Product(id: 'cottage_cheese', name: 'Творог 5%', category: 'Молочные продукты',
      caloriesPer100g: 121, proteinPer100g: 17.0, fatPer100g: 5.0, carbsPer100g: 3.0, fiberPer100g: 0,
      servingSize: 200, servingName: '1 пачка'),
    Product(id: 'butter', name: 'Масло сливочное', category: 'Молочные продукты',
      caloriesPer100g: 717, proteinPer100g: 0.9, fatPer100g: 81.0, carbsPer100g: 0.1, fiberPer100g: 0,
      servingSize: 10, servingName: '1 чайная ложка'),

    // === МЯСО И ПТИЦА ===
    Product(id: 'chicken_breast', name: 'Куриная грудка', category: 'Мясо и птица',
      caloriesPer100g: 165, proteinPer100g: 31.0, fatPer100g: 3.6, carbsPer100g: 0, fiberPer100g: 0,
      servingSize: 200, servingName: '1 филе'),
    Product(id: 'chicken_thigh', name: 'Бедро куриное', category: 'Мясо и птица',
      caloriesPer100g: 209, proteinPer100g: 26.0, fatPer100g: 11.0, carbsPer100g: 0, fiberPer100g: 0,
      servingSize: 150, servingName: '1 шт'),
    Product(id: 'beef', name: 'Говядина', category: 'Мясо и птица',
      caloriesPer100g: 250, proteinPer100g: 26.0, fatPer100g: 15.0, carbsPer100g: 0, fiberPer100g: 0,
      servingSize: 200, servingName: '1 стейк'),
    Product(id: 'pork', name: 'Свинина', category: 'Мясо и птица',
      caloriesPer100g: 242, proteinPer100g: 27.0, fatPer100g: 14.0, carbsPer100g: 0, fiberPer100g: 0,
      servingSize: 150, servingName: '1 порция'),
    Product(id: 'turkey_breast', name: 'Индейка грудка', category: 'Мясо и птица',
      caloriesPer100g: 135, proteinPer100g: 30.0, fatPer100g: 1.0, carbsPer100g: 0, fiberPer100g: 0,
      servingSize: 200, servingName: '1 филе'),
    Product(id: 'minced_meat', name: 'Фарш говяжий', category: 'Мясо и птица',
      caloriesPer100g: 260, proteinPer100g: 18.0, fatPer100g: 20.0, carbsPer100g: 0, fiberPer100g: 0,
      servingSize: 150, servingName: '1 порция'),

    // === РЫБА И МОРЕПРОДУКТЫ ===
    Product(id: 'salmon', name: 'Лосось', category: 'Рыба и морепродукты',
      caloriesPer100g: 208, proteinPer100g: 20.0, fatPer100g: 13.0, carbsPer100g: 0, fiberPer100g: 0,
      servingSize: 150, servingName: '1 стейк'),
    Product(id: 'tuna', name: 'Тунец', category: 'Рыба и морепродукты',
      caloriesPer100g: 144, proteinPer100g: 23.0, fatPer100g: 5.0, carbsPer100g: 0, fiberPer100g: 0,
      servingSize: 150, servingName: '1 банка'),
    Product(id: 'cod', name: 'Треска', category: 'Рыба и морепродукты',
      caloriesPer100g: 82, proteinPer100g: 18.0, fatPer100g: 0.7, carbsPer100g: 0, fiberPer100g: 0,
      servingSize: 150, servingName: '1 филе'),
    Product(id: 'shrimp', name: 'Креветки', category: 'Рыба и морепродукты',
      caloriesPer100g: 85, proteinPer100g: 20.0, fatPer100g: 0.5, carbsPer100g: 0, fiberPer100g: 0,
      servingSize: 100, servingName: '1 порция'),

    // === ЯЙЦА ===
    Product(id: 'eggs', name: 'Яйца куриные', category: 'Яйца',
      caloriesPer100g: 157, proteinPer100g: 12.6, fatPer100g: 10.6, carbsPer100g: 0.7, fiberPer100g: 0,
      servingSize: 55, servingName: '1 яйцо'),

    // === ОВОЩИ ===
    Product(id: 'potato', name: 'Картофель', category: 'Овощи',
      caloriesPer100g: 77, proteinPer100g: 2.0, fatPer100g: 0.1, carbsPer100g: 17.0, fiberPer100g: 2.2,
      servingSize: 200, servingName: '1 средний'),
    Product(id: 'tomato', name: 'Помидор', category: 'Овощи',
      caloriesPer100g: 18, proteinPer100g: 0.9, fatPer100g: 0.2, carbsPer100g: 3.9, fiberPer100g: 1.2,
      servingSize: 100, servingName: '1 средний'),
    Product(id: 'cucumber', name: 'Огурец', category: 'Овощи',
      caloriesPer100g: 15, proteinPer100g: 0.7, fatPer100g: 0.1, carbsPer100g: 3.6, fiberPer100g: 0.5,
      servingSize: 100, servingName: '1 средний'),
    Product(id: 'broccoli', name: 'Брокколи', category: 'Овощи',
      caloriesPer100g: 34, proteinPer100g: 2.8, fatPer100g: 0.4, carbsPer100g: 7.0, fiberPer100g: 2.6,
      servingSize: 100, servingName: '1 порция'),
    Product(id: 'carrot', name: 'Морковь', category: 'Овощи',
      caloriesPer100g: 41, proteinPer100g: 0.9, fatPer100g: 0.2, carbsPer100g: 10.0, fiberPer100g: 2.8,
      servingSize: 80, servingName: '1 средняя'),
    Product(id: 'onion', name: 'Лук репчатый', category: 'Овощи',
      caloriesPer100g: 40, proteinPer100g: 1.1, fatPer100g: 0.1, carbsPer100g: 9.3, fiberPer100g: 1.7,
      servingSize: 100, servingName: '1 средний'),
    Product(id: 'cabbage', name: 'Капуста белокочанная', category: 'Овощи',
      caloriesPer100g: 25, proteinPer100g: 1.3, fatPer100g: 0.1, carbsPer100g: 5.8, fiberPer100g: 2.5,
      servingSize: 100, servingName: '1 порция'),
    Product(id: 'pepper_bell', name: 'Перец болгарский', category: 'Овощи',
      caloriesPer100g: 31, proteinPer100g: 1.0, fatPer100g: 0.3, carbsPer100g: 6.0, fiberPer100g: 2.1,
      servingSize: 100, servingName: '1 средний'),
    Product(id: 'spinach', name: 'Шпинат', category: 'Овощи',
      caloriesPer100g: 23, proteinPer100g: 2.9, fatPer100g: 0.4, carbsPer100g: 3.6, fiberPer100g: 2.2,
      servingSize: 50, servingName: '1 порция'),
    Product(id: 'avocado', name: 'Авокадо', category: 'Овощи',
      caloriesPer100g: 160, proteinPer100g: 2.0, fatPer100g: 15.0, carbsPer100g: 9.0, fiberPer100g: 6.7,
      servingSize: 100, servingName: '0.5 шт'),
    Product(id: 'lettuce', name: 'Салат листовой', category: 'Овощи',
      caloriesPer100g: 15, proteinPer100g: 1.4, fatPer100g: 0.2, carbsPer100g: 2.9, fiberPer100g: 1.3,
      servingSize: 30, servingName: '1 порция'),
    Product(id: 'cucumber_pickle', name: 'Огурцы маринованные', category: 'Овощи',
      caloriesPer100g: 11, proteinPer100g: 0.4, fatPer100g: 0.1, carbsPer100g: 2.3, fiberPer100g: 0.7,
      servingSize: 50, servingName: '1 порция'),

    // === ФРУКТЫ ===
    Product(id: 'apple', name: 'Яблоко', category: 'Фрукты',
      caloriesPer100g: 52, proteinPer100g: 0.3, fatPer100g: 0.2, carbsPer100g: 14.0, fiberPer100g: 2.4,
      servingSize: 180, servingName: '1 среднее'),
    Product(id: 'banana', name: 'Банан', category: 'Фрукты',
      caloriesPer100g: 96, proteinPer100g: 1.1, fatPer100g: 0.2, carbsPer100g: 23.0, fiberPer100g: 2.6,
      servingSize: 120, servingName: '1 средний'),
    Product(id: 'orange', name: 'Апельсин', category: 'Фрукты',
      caloriesPer100g: 47, proteinPer100g: 0.9, fatPer100g: 0.1, carbsPer100g: 12.0, fiberPer100g: 2.4,
      servingSize: 150, servingName: '1 средний'),
    Product(id: 'grapes', name: 'Виноград', category: 'Фрукты',
      caloriesPer100g: 69, proteinPer100g: 0.7, fatPer100g: 0.2, carbsPer100g: 18.0, fiberPer100g: 0.9,
      servingSize: 100, servingName: '1 гроздь'),
    Product(id: 'strawberry', name: 'Клубника', category: 'Фрукты',
      caloriesPer100g: 32, proteinPer100g: 0.7, fatPer100g: 0.3, carbsPer100g: 8.0, fiberPer100g: 2.0,
      servingSize: 100, servingName: '1 порция'),
    Product(id: 'blueberry', name: 'Черника', category: 'Фрукты',
      caloriesPer100g: 57, proteinPer100g: 0.7, fatPer100g: 0.3, carbsPer100g: 14.0, fiberPer100g: 2.4,
      servingSize: 80, servingName: '1 стакан'),

    // === КРУПЫ И МАКАРОНЫ ===
    Product(id: 'rice_white', name: 'Рис белый', category: 'Крупы и макароны',
      caloriesPer100g: 130, proteinPer100g: 2.7, fatPer100g: 0.3, carbsPer100g: 28.0, fiberPer100g: 0.4,
      servingSize: 150, servingName: '1 порция'),
    Product(id: 'rice_brown', name: 'Рис бурый', category: 'Крупы и макароны',
      caloriesPer100g: 111, proteinPer100g: 2.6, fatPer100g: 0.9, carbsPer100g: 23.0, fiberPer100g: 1.8,
      servingSize: 150, servingName: '1 порция'),
    Product(id: 'pasta', name: 'Макароны', category: 'Крупы и макароны',
      caloriesPer100g: 131, proteinPer100g: 5.0, fatPer100g: 1.1, carbsPer100g: 25.0, fiberPer100g: 1.8,
      servingSize: 200, servingName: '1 порция'),
    Product(id: 'oatmeal', name: 'Овсянка', category: 'Крупы и макароны',
      caloriesPer100g: 71, proteinPer100g: 2.5, fatPer100g: 1.5, carbsPer100g: 12.0, fiberPer100g: 1.7,
      servingSize: 200, servingName: '1 тарелка'),
    Product(id: 'buckwheat', name: 'Гречка', category: 'Крупы и макароны',
      caloriesPer100g: 110, proteinPer100g: 4.2, fatPer100g: 1.1, carbsPer100g: 21.0, fiberPer100g: 2.7,
      servingSize: 150, servingName: '1 порция'),
    Product(id: 'quinoa', name: 'Киноа', category: 'Крупы и макароны',
      caloriesPer100g: 120, proteinPer100g: 4.4, fatPer100g: 1.9, carbsPer100g: 21.0, fiberPer100g: 2.8,
      servingSize: 150, servingName: '1 порция'),

    // === БОБОВЫЕ ===
    Product(id: 'lentils', name: 'Чечевица', category: 'Бобовые',
      caloriesPer100g: 116, proteinPer100g: 9.0, fatPer100g: 0.4, carbsPer100g: 20.0, fiberPer100g: 7.9,
      servingSize: 150, servingName: '1 порция'),
    Product(id: 'chickpeas', name: 'Нут', category: 'Бобовые',
      caloriesPer100g: 139, proteinPer100g: 8.9, fatPer100g: 2.6, carbsPer100g: 22.0, fiberPer100g: 6.4,
      servingSize: 150, servingName: '1 порция'),
    Product(id: 'beans', name: 'Фасоль', category: 'Бобовые',
      caloriesPer100g: 127, proteinPer100g: 8.7, fatPer100g: 0.3, carbsPer100g: 23.0, fiberPer100g: 6.4,
      servingSize: 150, servingName: '1 порция'),

    // === ОРЕХИ И СЕМЕНА ===
    Product(id: 'almonds', name: 'Миндаль', category: 'Орехи и семена',
      caloriesPer100g: 579, proteinPer100g: 21.0, fatPer100g: 50.0, carbsPer100g: 22.0, fiberPer100g: 12.5,
      servingSize: 30, servingName: '1 горсть'),
    Product(id: 'walnuts', name: 'Грецкие орехи', category: 'Орехи и семена',
      caloriesPer100g: 654, proteinPer100g: 15.0, fatPer100g: 65.0, carbsPer100g: 14.0, fiberPer100g: 6.7,
      servingSize: 30, servingName: '1 горсть'),
    Product(id: 'peanuts', name: 'Арахис', category: 'Орехи и семена',
      caloriesPer100g: 567, proteinPer100g: 26.0, fatPer100g: 49.0, carbsPer100g: 16.0, fiberPer100g: 8.5,
      servingSize: 30, servingName: '1 горсть'),
    Product(id: 'sunflower_seeds', name: 'Семечки подсолнуха', category: 'Орехи и семена',
      caloriesPer100g: 584, proteinPer100g: 21.0, fatPer100g: 51.0, carbsPer100g: 20.0, fiberPer100g: 8.6,
      servingSize: 30, servingName: '1 горсть'),

    // === МАСЛА И ЖИРЫ ===
    Product(id: 'olive_oil', name: 'Масло оливковое', category: 'Масла и жиры',
      caloriesPer100g: 884, proteinPer100g: 0, fatPer100g: 100.0, carbsPer100g: 0, fiberPer100g: 0,
      servingSize: 15, servingName: '1 ст. ложка'),
    Product(id: 'sunflower_oil', name: 'Масло подсолнечное', category: 'Масла и жиры',
      caloriesPer100g: 884, proteinPer100g: 0, fatPer100g: 100.0, carbsPer100g: 0, fiberPer100g: 0,
      servingSize: 15, servingName: '1 ст. ложка'),

    // === НАПИТКИ ===
    Product(id: 'water', name: 'Вода', category: 'Напитки',
      caloriesPer100g: 0, proteinPer100g: 0, fatPer100g: 0, carbsPer100g: 0, fiberPer100g: 0,
      servingSize: 250, servingName: '1 стакан'),
    Product(id: 'coffee_black', name: 'Кофе чёрный', category: 'Напитки',
      caloriesPer100g: 2, proteinPer100g: 0.1, fatPer100g: 0, carbsPer100g: 0, fiberPer100g: 0,
      servingSize: 200, servingName: '1 чашка'),
    Product(id: 'tea_green', name: 'Чай зелёный', category: 'Напитки',
      caloriesPer100g: 1, proteinPer100g: 0, fatPer100g: 0, carbsPer100g: 0, fiberPer100g: 0,
      servingSize: 200, servingName: '1 чашка'),
    Product(id: 'juice_orange', name: 'Сок апельсиновый', category: 'Напитки',
      caloriesPer100g: 45, proteinPer100g: 0.7, fatPer100g: 0.2, carbsPer100g: 10.0, fiberPer100g: 0.2,
      servingSize: 250, servingName: '1 стакан'),

    // === СЛАДОСТИ ===
    Product(id: 'chocolate_dark', name: 'Шоколад тёмный', category: 'Сладости',
      caloriesPer100g: 546, proteinPer100g: 7.8, fatPer100g: 31.0, carbsPer100g: 60.0, fiberPer100g: 8.0,
      servingSize: 20, servingName: '1 долька'),
    Product(id: 'chocolate_milk', name: 'Шоколад молочный', category: 'Сладости',
      caloriesPer100g: 535, proteinPer100g: 7.0, fatPer100g: 30.0, carbsPer100g: 59.0, fiberPer100g: 2.0,
      servingSize: 20, servingName: '1 долька'),
    Product(id: 'honey', name: 'Мёд', category: 'Сладости',
      caloriesPer100g: 304, proteinPer100g: 0.3, fatPer100g: 0, carbsPer100g: 82.0, fiberPer100g: 0.2,
      servingSize: 20, servingName: '1 ст. ложка'),
    Product(id: 'cookies_oatmeal', name: 'Печенье овсяное', category: 'Сладости',
      caloriesPer100g: 450, proteinPer100g: 6.5, fatPer100g: 17.0, carbsPer100g: 68.0, fiberPer100g: 3.0,
      servingSize: 30, servingName: '1 шт'),

    // === ГОТОВЫЕ БЛЮДА ===
    Product(id: 'soup_chicken', name: 'Суп куриный', category: 'Готовые блюда',
      caloriesPer100g: 36, proteinPer100g: 3.5, fatPer100g: 1.5, carbsPer100g: 2.5, fiberPer100g: 0.5,
      servingSize: 300, servingName: '1 тарелка'),
    Product(id: 'borscht', name: 'Борщ', category: 'Готовые блюда',
      caloriesPer100g: 49, proteinPer100g: 2.5, fatPer100g: 2.0, carbsPer100g: 5.0, fiberPer100g: 1.0,
      servingSize: 300, servingName: '1 тарелка'),
    Product(id: 'pilaf', name: 'Плов', category: 'Готовые блюда',
      caloriesPer100g: 180, proteinPer100g: 7.0, fatPer100g: 8.0, carbsPer100g: 20.0, fiberPer100g: 0.5,
      servingSize: 300, servingName: '1 порция'),
    Product(id: 'salad_greek', name: 'Салат греческий', category: 'Готовые блюда',
      caloriesPer100g: 95, proteinPer100g: 3.0, fatPer100g: 7.0, carbsPer100g: 4.0, fiberPer100g: 1.5,
      servingSize: 200, servingName: '1 порция'),
    Product(id: 'omelette', name: 'Омлет', category: 'Готовые блюда',
      caloriesPer100g: 154, proteinPer100g: 11.0, fatPer100g: 11.0, carbsPer100g: 2.0, fiberPer100g: 0,
      servingSize: 150, servingName: '1 порция'),
    Product(id: 'pizza', name: 'Пицца', category: 'Готовые блюда',
      caloriesPer100g: 266, proteinPer100g: 11.0, fatPer100g: 10.0, carbsPer100g: 33.0, fiberPer100g: 2.0,
      servingSize: 200, servingName: '2 куска'),
    Product(id: 'burger', name: 'Бургер', category: 'Готовые блюда',
      caloriesPer100g: 263, proteinPer100g: 14.0, fatPer100g: 12.0, carbsPer100g: 25.0, fiberPer100g: 1.0,
      servingSize: 200, servingName: '1 шт'),
  ];

  static List<Product> get all => _products;

  static List<String> get categories => _products.map((p) => p.category).toSet().toList()..sort();

  static List<Product> getByCategory(String category) => _products.where((p) => p.category == category).toList();

  static Product? getById(String id) {
    try {
      return _products.firstWhere((p) => p.id == id);
    } catch (_) {
      return null;
    }
  }

  static List<Product> search(String query) {
    if (query.isEmpty) return _products;
    final q = query.toLowerCase();
    return _products.where((p) =>
      p.name.toLowerCase().contains(q) ||
      p.category.toLowerCase().contains(q)
    ).toList();
  }

  /// Find best product match by name (for ML recognition)
  static Product? findBestMatch(String name) {
    final q = name.toLowerCase().trim();
    // Direct match
    final direct = _products.where((p) => p.name.toLowerCase() == q).toList();
    if (direct.length == 1) return direct.first;
    // Contains match
    final contains = _products.where((p) =>
      p.name.toLowerCase().contains(q) || q.contains(p.name.toLowerCase())
    ).toList();
    if (contains.isNotEmpty) return contains.first;
    return null;
  }
}
