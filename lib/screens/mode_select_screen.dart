import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/app_mode.dart';
import '../providers/nutrition_provider.dart';
import 'custom_mode_screen.dart';

class ModeSelectScreen extends StatelessWidget {
  const ModeSelectScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Select mode')),
      body: Consumer<NutritionProvider>(
        builder: (context, provider, _) {
          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              const Text('Choose app mode', style: TextStyle(fontSize: 16, color: Colors.grey)),
              const SizedBox(height: 16),
              ...AppMode.allModes.map((mode) => Card(
                margin: const EdgeInsets.symmetric(vertical: 6),
                child: RadioListTile<AppMode>(
                  title: Text(mode.name, style: const TextStyle(fontWeight: FontWeight.bold)),
                  subtitle: Text(mode.description),
                  value: mode,
                  groupValue: provider.currentMode,
                  onChanged: (m) {
                    if (m != null && m.id == 'custom') {
                      Navigator.push(context, MaterialPageRoute(builder: (_) => const CustomModeScreen()));
                    } else if (m != null) {
                      provider.setMode(m);
                      Navigator.pop(context);
                    }
                  },
                ),
              )),
              const SizedBox(height: 24),
              Card(
                color: Theme.of(context).colorScheme.tertiaryContainer,
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(children: [
                        Icon(Icons.info_outline, color: Theme.of(context).colorScheme.tertiary),
                        const SizedBox(width: 8),
                        const Text('What to choose?', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                      ]),
                      const SizedBox(height: 8),
                      const Text(
                        'Simple - just calories.\nDaily - full diary.\nMuscle gain - high protein.\nWeight loss + muscles - deficit.\nConstructor - customize everything.',
                        style: TextStyle(fontSize: 13),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}