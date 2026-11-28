import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:uuid/uuid.dart';
import '../models/user_profile.dart';
import '../models/app_mode.dart';
import '../providers/nutrition_provider.dart';

class CustomModeScreen extends StatefulWidget {
  const CustomModeScreen({super.key});

  @override
  State<CustomModeScreen> createState() => _CustomModeScreenState();
}

class _CustomModeScreenState extends State<CustomModeScreen> {
  late TextEditingController _calorieCtrl;
  late TextEditingController _proteinCtrl;
  late TextEditingController _fatCtrl;
  late TextEditingController _carbsCtrl;
  bool _mealPlanning = true;
  bool _fridgeScan = true;
  bool _storeScan = true;
  bool _recipeSuggest = true;
  final _uuid = const Uuid();

  @override
  void initState() {
    super.initState();
    final profile = context.read<NutritionProvider>().profile;
    _calorieCtrl = TextEditingController(text: profile?.dailyCalorieTarget.toInt().toString() ?? '2000');
    _proteinCtrl = TextEditingController(text: profile?.dailyProteinTarget.toInt().toString() ?? '100');
    _fatCtrl = TextEditingController(text: profile?.dailyFatTarget.toInt().toString() ?? '55');
    _carbsCtrl = TextEditingController(text: profile?.dailyCarbsTarget.toInt().toString() ?? '250');
  }

  @override
  void dispose() {
    _calorieCtrl.dispose();
    _proteinCtrl.dispose();
    _fatCtrl.dispose();
    _carbsCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Конструктор режима')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const Text('Настройте параметры под себя',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          const Text('Эти значения будут использоваться для расчёта дневных норм',
            style: TextStyle(color: Colors.grey, fontSize: 14)),
          const SizedBox(height: 24),

          const Text('Дневные нормы:', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
          const SizedBox(height: 12),
          TextFormField(
            controller: _calorieCtrl,
            decoration: const InputDecoration(labelText: 'Калории (ккал/день)', prefixIcon: Icon(Icons.local_fire_department)),
            keyboardType: TextInputType.number,
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: TextFormField(
                  controller: _proteinCtrl,
                  decoration: const InputDecoration(labelText: 'Белки (г)', prefixIcon: Icon(Icons.fitness_center)),
                  keyboardType: TextInputType.number,
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: TextFormField(
                  controller: _fatCtrl,
                  decoration: const InputDecoration(labelText: 'Жиры (г)', prefixIcon: Icon(Icons.water_drop)),
                  keyboardType: TextInputType.number,
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: TextFormField(
                  controller: _carbsCtrl,
                  decoration: const InputDecoration(labelText: 'Углеводы (г)', prefixIcon: Icon(Icons.grass)),
                  keyboardType: TextInputType.number,
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),

          const Text('Функции:', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
          const SizedBox(height: 8),
          CheckboxListTile(
            title: const Text('Планирование меню'),
            subtitle: const Text('Создание рецептов и меню на день'),
            value: _mealPlanning,
            onChanged: (v) => setState(() => _mealPlanning = v!),
          ),
          CheckboxListTile(
            title: const Text('Сканирование холодильника'),
            subtitle: const Text('Определение продуктов в холодильнике по фото'),
            value: _fridgeScan,
            onChanged: (v) => setState(() => _fridgeScan = v!),
          ),
          CheckboxListTile(
            title: const Text('Сканирование магазина'),
            subtitle: const Text('Создание меню из продуктов в магазине'),
            value: _storeScan,
            onChanged: (v) => setState(() => _storeScan = v!),
          ),
          CheckboxListTile(
            title: const Text('Рекомендации рецептов'),
            subtitle: const Text('Предложения блюд из доступных продуктов'),
            value: _recipeSuggest,
            onChanged: (v) => setState(() => _recipeSuggest = v!),
          ),

          const SizedBox(height: 32),
          FilledButton.icon(
            onPressed: _saveCustomMode,
            icon: const Icon(Icons.check),
            label: const Text('Применить настройки'),
            style: FilledButton.styleFrom(
              padding: const EdgeInsets.symmetric(vertical: 16),
              textStyle: const TextStyle(fontSize: 16),
            ),
          ),
        ],
      ),
    );
  }

  void _saveCustomMode() {
    final mode = AppMode(
      id: _uuid.v4(),
      name: 'Мой режим',
      description: 'Пользовательские настройки',
      customCalorieTarget: double.tryParse(_calorieCtrl.text),
      customProteinTarget: double.tryParse(_proteinCtrl.text),
      customFatTarget: double.tryParse(_fatCtrl.text),
      customCarbsTarget: double.tryParse(_carbsCtrl.text),
      mealPlanningEnabled: _mealPlanning,
      fridgeScanEnabled: _fridgeScan,
      storeScanEnabled: _storeScan,
      recipeSuggestionEnabled: _recipeSuggest,
    );
    context.read<NutritionProvider>().setMode(mode);
    Navigator.of(context).popUntil((route) => route.isFirst);
  }
}
