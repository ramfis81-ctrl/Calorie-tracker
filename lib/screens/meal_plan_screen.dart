import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/nutrition_provider.dart';

class MealPlanScreen extends StatelessWidget {
  const MealPlanScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<NutritionProvider>(
      builder: (context, provider, _) {
        return Scaffold(
          appBar: AppBar(title: const Text('Планы питания')),
          body: provider.mealPlans.isEmpty
              ? const Center(child: Text('Нет сохранённых планов'))
              : ListView.builder(
                  itemCount: provider.mealPlans.length,
                  itemBuilder: (ctx, i) {
                    final plan = provider.mealPlans[i];
                    return Card(
                      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                      child: ListTile(
                        title: Text(plan.name),
                        subtitle: Text('${plan.meals.length} блюд • ${plan.totalCalories.toInt()} ккал'),
                        trailing: IconButton(
                          icon: const Icon(Icons.delete_outline, color: Colors.red),
                          onPressed: () => provider.removeMealPlan(plan.id),
                        ),
                      ),
                    );
                  },
                ),
        );
      },
    );
  }
}
