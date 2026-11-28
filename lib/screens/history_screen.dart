import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/nutrition_provider.dart';

class HistoryScreen extends StatelessWidget {
  const HistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<NutritionProvider>(
      builder: (context, provider, _) {
        final entries = provider.allEntries;
        // Group by date
        final grouped = <String, List>{};
        for (final entry in entries) {
          final key = '${entry.timestamp.day}/${entry.timestamp.month}/${entry.timestamp.year}';
          grouped.putIfAbsent(key, () => []).add(entry);
        }

        return Scaffold(
          appBar: AppBar(title: const Text('История')),
          body: entries.isEmpty
              ? const Center(child: Text('Нет записей'))
              : ListView(
                  padding: const EdgeInsets.all(16),
                  children: grouped.entries.map((entry) {
                    final dateKey = entry.key;
                    final dayEntries = entry.value as List;
                    final totalCals = dayEntries.fold<num>(0, (s, e) => s + e.calories).toInt();
                    return Card(
                      margin: const EdgeInsets.symmetric(vertical: 6),
                      child: ExpansionTile(
                        title: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(dateKey, style: const TextStyle(fontWeight: FontWeight.bold)),
                            Text('$totalCals ккал', style: TextStyle(
                              color: Theme.of(context).colorScheme.primary,
                              fontWeight: FontWeight.bold,
                            )),
                          ],
                        ),
                        children: dayEntries.map((e) => ListTile(
                          leading: CircleAvatar(
                            radius: 16,
                            backgroundColor: Colors.green.shade50,
                            child: Text(e.productName.substring(0, 1)),
                          ),
                          title: Text(e.productName),
                          subtitle: Text('${e.grams.toInt()}г • ${e.calories.toInt()} ккал'),
                          trailing: Text('${e.protein.toInt()}б ${e.fat.toInt()}ж ${e.carbs.toInt()}у',
                            style: const TextStyle(fontSize: 12, color: Colors.grey)),
                        )).toList(),
                      ),
                    );
                  }).toList(),
                ),
        );
      },
    );
  }
}
