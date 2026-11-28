import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/user_profile.dart';
import '../providers/nutrition_provider.dart';

class ProfileScreen extends StatefulWidget {
  final bool isInitialSetup;
  const ProfileScreen({super.key, this.isInitialSetup = false});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _nameCtrl;
  late TextEditingController _heightCtrl;
  late TextEditingController _weightCtrl;
  late TextEditingController _ageCtrl;
  Gender _gender = Gender.male;
  ActivityLevel _activity = ActivityLevel.moderate;
  Goal _goal = Goal.maintain;
  late TextEditingController _targetWeightCtrl;
  late TextEditingController _weeklyGoalCtrl;
  late TextEditingController _proteinCtrl;

  @override
  void initState() {
    super.initState();
    final profile = context.read<NutritionProvider>().profile;
    _nameCtrl = TextEditingController(text: profile?.name ?? '');
    _heightCtrl = TextEditingController(text: profile?.heightCm.toString() ?? '170');
    _weightCtrl = TextEditingController(text: profile?.weightKg.toString() ?? '70');
    _ageCtrl = TextEditingController(text: profile?.age.toString() ?? '30');
    _targetWeightCtrl = TextEditingController(text: profile?.targetWeightKg?.toString() ?? '');
    _weeklyGoalCtrl = TextEditingController(text: profile?.weeklyGoalKg?.toString() ?? '0.5');
    _proteinCtrl = TextEditingController(text: profile?.proteinPerKg?.toString() ?? '');
    if (profile != null) {
      _gender = profile.gender;
      _activity = profile.activityLevel;
      _goal = profile.goal;
    }
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _heightCtrl.dispose();
    _weightCtrl.dispose();
    _ageCtrl.dispose();
    _targetWeightCtrl.dispose();
    _weeklyGoalCtrl.dispose();
    _proteinCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.isInitialSetup ? 'Настройка профиля' : 'Профиль'),
        automaticallyImplyLeading: !widget.isInitialSetup,
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            if (widget.isInitialSetup)
              Padding(
                padding: const EdgeInsets.only(bottom: 24),
                child: Column(
                  children: [
                    Icon(Icons.fitness_center, size: 80, color: Theme.of(context).colorScheme.primary),
                    const SizedBox(height: 16),
                    Text('Добро пожаловать!',
                      style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold)),
                    const SizedBox(height: 8),
                    Text('Заполните данные для расчёта калорий',
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: Colors.grey)),
                  ],
                ),
              ),

            TextFormField(
              controller: _nameCtrl,
              decoration: const InputDecoration(labelText: 'Имя', prefixIcon: Icon(Icons.person)),
            ),
            const SizedBox(height: 16),

            Row(
              children: [
                Expanded(
                  child: TextFormField(
                    controller: _heightCtrl,
                    decoration: const InputDecoration(labelText: 'Рост (см)', prefixIcon: Icon(Icons.height)),
                    keyboardType: TextInputType.number,
                    validator: (v) => v == null || v.isEmpty ? 'Обязательно' : null,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: TextFormField(
                    controller: _weightCtrl,
                    decoration: const InputDecoration(labelText: 'Вес (кг)', prefixIcon: Icon(Icons.monitor_weight)),
                    keyboardType: TextInputType.number,
                    validator: (v) => v == null || v.isEmpty ? 'Обязательно' : null,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),

            TextFormField(
              controller: _ageCtrl,
              decoration: const InputDecoration(labelText: 'Возраст', prefixIcon: Icon(Icons.cake)),
              keyboardType: TextInputType.number,
              validator: (v) => v == null || v.isEmpty ? 'Обязательно' : null,
            ),
            const SizedBox(height: 16),

            DropdownButtonFormField<Gender>(
              value: _gender,
              decoration: const InputDecoration(labelText: 'Пол', prefixIcon: Icon(Icons.face)),
              items: const [
                DropdownMenuItem(value: Gender.male, child: Text('Мужской')),
                DropdownMenuItem(value: Gender.female, child: Text('Женский')),
              ],
              onChanged: (v) => setState(() => _gender = v!),
            ),
            const SizedBox(height: 16),

            DropdownButtonFormField<ActivityLevel>(
              value: _activity,
              decoration: const InputDecoration(labelText: 'Активность', prefixIcon: Icon(Icons.directions_run)),
              items: ActivityLevel.values.map((a) =>
                DropdownMenuItem(value: a, child: Text(a.label))).toList(),
              onChanged: (v) => setState(() => _activity = v!),
            ),
            const SizedBox(height: 16),

            DropdownButtonFormField<Goal>(
              value: _goal,
              decoration: const InputDecoration(labelText: 'Цель', prefixIcon: Icon(Icons.flag)),
              items: Goal.values.map((g) =>
                DropdownMenuItem(value: g, child: Text(g.label))).toList(),
              onChanged: (v) => setState(() => _goal = v!),
            ),
            const SizedBox(height: 16),

            if (_goal == Goal.loseWeight || _goal == Goal.loseWeightKeepMuscle) ...[
              TextFormField(
                controller: _targetWeightCtrl,
                decoration: const InputDecoration(labelText: 'Целевой вес (кг)', prefixIcon: Icon(Icons.track_changes)),
                keyboardType: TextInputType.number,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _weeklyGoalCtrl,
                decoration: const InputDecoration(labelText: 'Недельная цель (кг)', prefixIcon: Icon(Icons.trending_down)),
                keyboardType: TextInputType.number,
              ),
              const SizedBox(height: 12),
            ],

            if (_goal == Goal.gainMuscle || _goal == Goal.loseWeightKeepMuscle)
              TextFormField(
                controller: _proteinCtrl,
                decoration: const InputDecoration(
                  labelText: 'Белок на кг веса (г)',
                  hintText: 'По умолчанию 2.0-2.2',
                  prefixIcon: Icon(Icons.fitness_center),
                ),
                keyboardType: TextInputType.number,
              ),

            const SizedBox(height: 32),

            FilledButton.icon(
              onPressed: _saveProfile,
              icon: Icon(widget.isInitialSetup ? Icons.arrow_forward : Icons.save),
              label: Text(widget.isInitialSetup ? 'Продолжить' : 'Сохранить'),
              style: FilledButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 16),
                textStyle: const TextStyle(fontSize: 16),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _saveProfile() {
    if (!_formKey.currentState!.validate()) return;

    final height = double.tryParse(_heightCtrl.text.replaceAll(',', '.'));
    final weight = double.tryParse(_weightCtrl.text.replaceAll(',', '.'));
    final age = int.tryParse(_ageCtrl.text);
    if (height == null || weight == null || age == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Проверьте рост, вес и возраст: нужны числа')),
      );
      return;
    }

    final profile = UserProfile(
      name: _nameCtrl.text,
      heightCm: height,
      weightKg: weight,
      age: age,
      gender: _gender,
      activityLevel: _activity,
      goal: _goal,
      targetWeightKg: _targetWeightCtrl.text.isNotEmpty ? double.tryParse(_targetWeightCtrl.text.replaceAll(',', '.')) : null,
      weeklyGoalKg: _weeklyGoalCtrl.text.isNotEmpty ? double.tryParse(_weeklyGoalCtrl.text.replaceAll(',', '.')) : null,
      proteinPerKg: _proteinCtrl.text.isNotEmpty ? double.tryParse(_proteinCtrl.text.replaceAll(',', '.')) : null,
    );

    context.read<NutritionProvider>().saveProfile(profile);
    if (!widget.isInitialSetup) Navigator.pop(context);
  }
}
