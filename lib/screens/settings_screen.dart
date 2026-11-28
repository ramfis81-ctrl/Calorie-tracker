import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/nutrition_provider.dart';
import 'profile_screen.dart';
import 'mode_select_screen.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<NutritionProvider>(
      builder: (context, provider, _) {
        final profile = provider.profile;
        return Scaffold(
          appBar: AppBar(title: const Text('Настройки')),
          body: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              // Profile card
              Card(
                child: ListTile(
                  leading: CircleAvatar(
                    radius: 30,
                    backgroundColor: Theme.of(context).colorScheme.primaryContainer,
                    child: Text(profile?.name.isNotEmpty == true
                        ? profile!.name.substring(0, 1).toUpperCase()
                        : '?',
                      style: TextStyle(fontSize: 24, color: Theme.of(context).colorScheme.primary)),
                  ),
                  title: Text(profile?.name ?? 'Не указано',
                    style: const TextStyle(fontWeight: FontWeight.bold)),
                  subtitle: Text('${profile?.heightCm.toInt()}см • ${profile?.weightKg.toInt()}кг • ${profile?.age} лет'),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () => Navigator.push(context, MaterialPageRoute(
                    builder: (_) => const ProfileScreen(),
                  )),
                ),
              ),
              const SizedBox(height: 16),

              // Mode
              Card(
                child: ListTile(
                  leading: const Icon(Icons.tune),
                  title: const Text('Режим работы'),
                  subtitle: Text(provider.currentMode.name),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () => Navigator.push(context, MaterialPageRoute(
                    builder: (_) => const ModeSelectScreen(),
                  )),
                ),
              ),
              const SizedBox(height: 16),

              // Stats
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('Статистика', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                      const SizedBox(height: 12),
                      _StatRow('Всего записей', '${provider.allEntries.length}'),
                      _StatRow('Сохранённых меню', '${provider.mealPlans.length}'),
                      _StatRow('Продуктов в холодильнике', '${provider.fridgeProducts.length}'),
                      if (profile != null) ...[
                        const Divider(),
                        _StatRow('BMR', '${profile.bmr.toInt()} ккал'),
                        _StatRow('TDEE', '${profile.tdee.toInt()} ккал'),
                        _StatRow('Цель калорий', '${profile.dailyCalorieTarget.toInt()} ккал/день'),
                      ],
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),

              // About
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('О приложении', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                      const SizedBox(height: 8),
                      const Text('Calorie Tracker v1.0.0'),
                      const SizedBox(height: 4),
                      const Text('Приложение для подсчёта калорий по фото продуктов',
                        style: TextStyle(color: Colors.grey, fontSize: 13)),
                      const SizedBox(height: 8),
                      const Text('Данные: БЖУ на 100г продукта. Калькулятор использует формулу Mifflin-St Jeor.',
                        style: TextStyle(color: Colors.grey, fontSize: 12)),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _StatRow extends StatelessWidget {
  final String label;
  final String value;
  const _StatRow(this.label, this.value);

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
