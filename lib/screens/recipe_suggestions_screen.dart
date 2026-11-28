import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:uuid/uuid.dart';
import '../models/meal_plan.dart';
import '../models/food_entry.dart';
import '../providers/nutrition_provider.dart';

class RecipeSuggestionsScreen extends StatelessWidget {
  final List<MealPlan>? suggestions;
  const RecipeSuggestionsScreen({super.key, this.suggestions});

  @override
  Widget build(BuildContext context) {
    return Consumer<NutritionProvider>(
      builder: (context, provider, _) {
        final plans = suggestions ?? provider.suggestRecipesFromFridge();
        return Scaffold(
          appBar: AppBar(title: const Text('Рецепты и меню')),
          body: plans.isEmpty
              ? const Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.kitchen, size: 80, color: Colors.grey),
                      SizedBox(height: 16),
                      Text('Нет предложений', style: TextStyle(fontSize: 18)),
                      SizedBox(height: 8),
                      Text('Добавьте продукты в холодильник'),
                    ],
                  ),
                )
              : ListView(
                  padding: const EdgeInsets.all(16),
                  children: [
                    const Text('Предложения из ваших продуктов:',
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 16),
                    ...plans.map((plan) => Card(
                      margin: const EdgeInsets.symmetric(vertical: 6),
                      child: ExpansionTile(
                        leading: CircleAvatar(
                          backgroundColor: Theme.of(context).colorScheme.primaryContainer,
                          child: Text(plan.name.substring(0, 1)),
                        ),
                        title: Text(plan.name, style: const TextStyle(fontWeight: FontWeight.bold)),
                        subtitle: Text(plan.description.isNotEmpty ? plan.description : 'Сбалансированное блюдо'),
                        children: [
                          ...plan.meals.map((meal) => ListTile(
                            leading: CircleAvatar(
                              radius: 16,
                              child: Text(meal.productName.substring(0, 1)),
                            ),
                            title: Text(meal.productName),
                            subtitle: Text('${meal.grams.toInt()}г • ${meal.calories.toInt()} ккал'),
                            trailing: Text('${meal.protein.toInt()}б ${meal.fat.toInt()}ж ${meal.carbs.toInt()}у',
                              style: const TextStyle(fontSize: 11, color: Colors.grey)),
                          )),
                          Padding(
                            padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text('Всего: ${plan.totalCalories.toInt()} ккал',
                                  style: TextStyle(fontWeight: FontWeight.bold,
                                    color: Theme.of(context).colorScheme.primary)),
                                FilledButton.tonalIcon(
                                  onPressed: () {
                                    for (final meal in plan.meals) {
                                      provider.addEntry(meal);
                                    }
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      const SnackBar(content: Text('Блюдо добавлено в дневник')),
                                    );
                                  },
                                  icon: const Icon(Icons.add, size: 16),
                                  label: const Text('В дневник'),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    )),
                    const SizedBox(height: 16),
                    FilledButton.icon(
                      onPressed: () {
                        final generated = provider.generateDailyMenu();
                        for (final plan in generated) {
                          for (final meal in plan.meals) {
                            provider.addEntry(meal);
                          }
                        }
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('Меню на день создано!')),
                        );
                        Navigator.pop(context);
                      },
                      icon: const Icon(Icons.auto_awesome),
                      label: const Text('Создать меню на день'),
                      style: FilledButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 16),
                      ),
                    ),
                  ],
                ),
        );
      },
    );
  }
}
