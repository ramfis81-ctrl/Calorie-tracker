import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:fl_chart/fl_chart.dart';
import '../providers/nutrition_provider.dart';
import '../models/user_profile.dart';

class AnalysisScreen extends StatelessWidget {
  const AnalysisScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<NutritionProvider>(
      builder: (context, provider, _) {
        return Scaffold(
          appBar: AppBar(title: const Text('Анализ питания')),
          body: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              // Calorie gauge
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    children: [
                      const Text('Сегодня', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                      const SizedBox(height: 20),
                      SizedBox(
                        height: 200,
                        child: _hasMacroData(provider)
                            ? PieChart(
                                PieChartData(
                                  sections: [
                                    PieChartSectionData(
                                      value: provider.dailyProtein * 4,
                                      title: '${provider.dailyProtein.toInt()}г',
                                      color: Colors.blue,
                                      radius: 60,
                                      titleStyle: const TextStyle(fontSize: 12, color: Colors.white, fontWeight: FontWeight.bold),
                                    ),
                                    PieChartSectionData(
                                      value: provider.dailyFat * 9,
                                      title: '${provider.dailyFat.toInt()}г',
                                      color: Colors.orange,
                                      radius: 60,
                                      titleStyle: const TextStyle(fontSize: 12, color: Colors.white, fontWeight: FontWeight.bold),
                                    ),
                                    PieChartSectionData(
                                      value: provider.dailyCarbs * 4,
                                      title: '${provider.dailyCarbs.toInt()}г',
                                      color: Colors.brown,
                                      radius: 60,
                                      titleStyle: const TextStyle(fontSize: 12, color: Colors.white, fontWeight: FontWeight.bold),
                                    ),
                                  ],
                                  sectionsSpace: 2,
                                  centerSpaceRadius: 40,
                                ),
                              )
                            : const Center(
                                child: Text('Нет данных за сегодня',
                                  style: TextStyle(color: Colors.grey)),
                              ),
                      ),
                      const SizedBox(height: 12),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          _LegendDot(Colors.blue, 'Белки'),
                          const SizedBox(width: 16),
                          _LegendDot(Colors.orange, 'Жиры'),
                          const SizedBox(width: 16),
                          _LegendDot(Colors.brown, 'Углеводы'),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),

              // Daily totals
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('Дневные нормы', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                      const SizedBox(height: 12),
                      _ProgressRow('Калории', provider.dailyCalories, provider.targetCalories, 'ккал',
                        Theme.of(context).colorScheme.primary),
                      _ProgressRow('Белки', provider.dailyProtein, provider.targetProtein, 'г', Colors.blue),
                      _ProgressRow('Жиры', provider.dailyFat, provider.targetFat, 'г', Colors.orange),
                      _ProgressRow('Углеводы', provider.dailyCarbs, provider.targetCarbs, 'г', Colors.brown),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),

              // BMR/TDEE info
              if (provider.profile != null) ...[
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text('Метаболизм', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                        const SizedBox(height: 12),
                        _InfoRow('BMR (базовый обмен)', '${provider.profile!.bmr.toInt()} ккал'),
                        _InfoRow('TDEE (с активностью)', '${provider.profile!.tdee.toInt()} ккал'),
                        _InfoRow('Цель калорий', '${provider.profile!.dailyCalorieTarget.toInt()} ккал'),
                      ],
                    ),
                  ),
                ),
              ],
            ],
          ),
        );
      },
    );
  }
}

/// PieChart бросает NaN при сумме значений == 0, поэтому пустой день
/// показываем текстом, а не пустым кругом.
bool _hasMacroData(NutritionProvider provider) =>
    (provider.dailyProtein + provider.dailyFat + provider.dailyCarbs) > 0;

class _LegendDot extends StatelessWidget {
  final Color color;
  final String label;
  const _LegendDot(this.color, this.label);

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(width: 12, height: 12, decoration: BoxDecoration(color: color, shape: BoxShape.circle)),
        const SizedBox(width: 4),
        Text(label, style: const TextStyle(fontSize: 13)),
      ],
    );
  }
}

class _ProgressRow extends StatelessWidget {
  final String label;
  final double current;
  final double target;
  final String unit;
  final Color color;

  const _ProgressRow(this.label, this.current, this.target, this.unit, this.color);

  @override
  Widget build(BuildContext context) {
    final percent = target > 0 ? (current / target).clamp(0.0, 1.0).toDouble() : 0.0;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(label, style: const TextStyle(fontSize: 14)),
              Text('${current.toInt()}/${target.toInt()} $unit',
                style: TextStyle(fontWeight: FontWeight.bold, color: color, fontSize: 14)),
            ],
          ),
          const SizedBox(height: 4),
          ClipRRect(
            borderRadius: BorderRadius.circular(6),
            child: LinearProgressIndicator(
              value: percent,
              backgroundColor: Colors.grey.shade200,
              color: current > target ? Colors.red : color,
              minHeight: 8,
            ),
          ),
        ],
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  final String label;
  final String value;
  const _InfoRow(this.label, this.value);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(fontSize: 14)),
          Text(value, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
        ],
      ),
    );
  }
}
