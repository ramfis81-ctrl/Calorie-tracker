import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:percent_indicator/percent_indicator.dart';
import '../providers/nutrition_provider.dart';
import 'mode_select_screen.dart';
import 'history_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<NutritionProvider>(
      builder: (context, provider, _) {
        return Scaffold(
          appBar: AppBar(
            title: const Text('Calorie Tracker'),
            actions: [
              IconButton(
                icon: const Icon(Icons.tune),
                tooltip: 'Режимы',
                onPressed: () => Navigator.push(context, MaterialPageRoute(
                  builder: (_) => const ModeSelectScreen(),
                )),
              ),
            ],
          ),
          body: RefreshIndicator(
            onRefresh: () async => provider.notifyListeners(),
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                // Mode indicator
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                  decoration: BoxDecoration(
                    color: Theme.of(context).colorScheme.primaryContainer,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Row(
                    children: [
                      Icon(Icons.speed, color: Theme.of(context).colorScheme.primary),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Режим: ${provider.currentMode.name}',
                              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                            Text(provider.currentMode.description,
                              style: TextStyle(color: Theme.of(context).colorScheme.onSurfaceVariant, fontSize: 13)),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),

                // Progress cards
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text('Дневная норма', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                            Text(
                              '${provider.dailyCalories.toInt()} / ${provider.targetCalories.toInt()} ккал',
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                color: provider.dailyCalories > provider.targetCalories
                                    ? Colors.red : Theme.of(context).colorScheme.primary,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 16),
                        LinearPercentIndicator(
                          percent: provider.targetCalories > 0
                              ? (provider.dailyCalories / provider.targetCalories).clamp(0.0, 1.0).toDouble()
                              : 0.0,
                          progressColor: provider.dailyCalories > provider.targetCalories
                              ? Colors.red : Theme.of(context).colorScheme.primary,
                          backgroundColor: Colors.grey.shade200,
                          barRadius: const Radius.circular(8),
                          lineHeight: 12,
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 16),

                // Macronutrients row
                Row(
                  children: [
                    Expanded(child: _MacroCard(
                      label: 'Белки',
                      current: provider.dailyProtein,
                      target: provider.targetProtein,
                      unit: 'г',
                      color: Colors.blue,
                      icon: Icons.fitness_center,
                    )),
                    const SizedBox(width: 8),
                    Expanded(child: _MacroCard(
                      label: 'Жиры',
                      current: provider.dailyFat,
                      target: provider.targetFat,
                      unit: 'г',
                      color: Colors.orange,
                      icon: Icons.water_drop,
                    )),
                    const SizedBox(width: 8),
                    Expanded(child: _MacroCard(
                      label: 'Углеводы',
                      current: provider.dailyCarbs,
                      target: provider.targetCarbs,
                      unit: 'г',
                      color: Colors.brown,
                      icon: Icons.grass,
                    )),
                  ],
                ),
                const SizedBox(height: 16),

                // Today entries
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text('Сегодня', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                    TextButton.icon(
                      onPressed: () => Navigator.push(context, MaterialPageRoute(
                        builder: (_) => const HistoryScreen(),
                      )),
                      icon: const Icon(Icons.history, size: 18),
                      label: const Text('История'),
                    ),
                  ],
                ),
                const SizedBox(height: 8),

                if (provider.todayEntries.isEmpty)
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(32),
                      child: Column(
                        children: [
                          Icon(Icons.restaurant, size: 64, color: Colors.grey.shade300),
                          const SizedBox(height: 16),
                          Text('Нет записей за сегодня',
                            style: TextStyle(color: Colors.grey.shade500, fontSize: 16)),
                          const SizedBox(height: 8),
                          Text('Нажмите + чтобы добавить продукт',
                            style: TextStyle(color: Colors.grey.shade400, fontSize: 13)),
                        ],
                      ),
                    ),
                  )
                else
                  ...provider.todayEntries.map((entry) => Card(
                    margin: const EdgeInsets.symmetric(vertical: 4),
                    child: ListTile(
                      leading: CircleAvatar(
                        backgroundColor: _mealColor(entry.mealType),
                        child: Text(_mealIcon(entry.mealType), style: const TextStyle(fontSize: 20)),
                      ),
                      title: Text(entry.productName),
                      subtitle: Text('${entry.grams.toInt()}г • ${entry.calories.toInt()} ккал'),
                      trailing: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Text('${entry.protein.toInt()}б ${entry.fat.toInt()}ж ${entry.carbs.toInt()}у',
                            style: const TextStyle(fontSize: 12, color: Colors.grey)),
                          Text(_mealTypeLabel(entry.mealType),
                            style: const TextStyle(fontSize: 11, color: Colors.grey)),
                        ],
                      ),
                      onLongPress: () => _showDeleteDialog(context, provider, entry.id),
                    ),
                  )),
              ],
            ),
          ),
        );
      },
    );
  }

  void _showDeleteDialog(BuildContext context, NutritionProvider provider, String id) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Удалить запись?'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Отмена')),
          TextButton(
            onPressed: () {
              provider.removeEntry(id);
              Navigator.pop(ctx);
            },
            child: const Text('Удалить', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }

  Color _mealColor(String type) {
    switch (type) {
      case 'breakfast': return Colors.orange.shade100;
      case 'lunch': return Colors.green.shade100;
      case 'dinner': return Colors.blue.shade100;
      case 'snack': return Colors.purple.shade100;
      default: return Colors.grey.shade100;
    }
  }

  String _mealIcon(String type) {
    switch (type) {
      case 'breakfast': return '🌅';
      case 'lunch': return '☀️';
      case 'dinner': return '🌙';
      case 'snack': return '🍪';
      default: return '🍽';
    }
  }

  String _mealTypeLabel(String type) {
    switch (type) {
      case 'breakfast': return 'Завтрак';
      case 'lunch': return 'Обед';
      case 'dinner': return 'Ужин';
      case 'snack': return 'Перекус';
      default: return type;
    }
  }
}

class _MacroCard extends StatelessWidget {
  final String label;
  final double current;
  final double target;
  final String unit;
  final Color color;
  final IconData icon;

  const _MacroCard({
    required this.label,
    required this.current,
    required this.target,
    required this.unit,
    required this.color,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    final percent = target > 0 ? (current / target).clamp(0.0, 1.0).toDouble() : 0.0;
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            Icon(icon, color: color, size: 28),
            const SizedBox(height: 8),
            Text('${current.toInt()}/${target.toInt()}',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: color)),
            Text(unit, style: TextStyle(color: Colors.grey.shade600, fontSize: 12)),
            const SizedBox(height: 8),
            LinearPercentIndicator(
              percent: percent,
              progressColor: color,
              backgroundColor: Colors.grey.shade200,
              barRadius: const Radius.circular(4),
              lineHeight: 6,
            ),
            const SizedBox(height: 4),
            Text(label, style: TextStyle(color: Colors.grey.shade600, fontSize: 11)),
          ],
        ),
      ),
    );
  }
}