import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:image_picker/image_picker.dart';
import '../data/product_database.dart';
import '../models/product.dart';
import '../providers/nutrition_provider.dart';
import 'recipe_suggestions_screen.dart';

class FridgeScreen extends StatefulWidget {
  const FridgeScreen({super.key});
  @override
  State<FridgeScreen> createState() => _FridgeScreenState();
}

class _FridgeScreenState extends State<FridgeScreen> {
  final _imagePicker = ImagePicker();
  bool _isScanning = false;

  @override
  Widget build(BuildContext context) {
    return Consumer<NutritionProvider>(
      builder: (context, provider, _) {
        final fridgeProducts = provider.fridgeProducts;
        return Scaffold(
          appBar: AppBar(
            title: const Text('Kholodilnik'),
            actions: [
              if (fridgeProducts.isNotEmpty)
                IconButton(
                  icon: const Icon(Icons.delete_sweep),
                  tooltip: 'Ochistit',
                  onPressed: () => showDialog(
                    context: context,
                    builder: (ctx) => AlertDialog(
                      title: const Text('Ochistit kholodilnik?'),
                      actions: [
                        TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Otmena')),
                        TextButton(
                          onPressed: () {
                            provider.clearFridge();
                            Navigator.pop(ctx);
                          },
                          child: const Text('Ochistit', style: TextStyle(color: Colors.red)),
                        ),
                      ],
                    ),
                  ),
                ),
            ],
          ),
          body: _isScanning
              ? const Center(child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    CircularProgressIndicator(),
                    SizedBox(height: 16),
                    Text('Scanning...'),
                  ],
                ))
              : Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(16),
                      child: Row(
                        children: [
                          Expanded(child: _ActionCard(icon: Icons.camera_alt, label: 'Scan fridge', onTap: _scanFridge)),
                          const SizedBox(width: 12),
                          Expanded(child: _ActionCard(icon: Icons.store, label: 'Scan store', onTap: _scanStore)),
                        ],
                      ),
                    ),
                    if (fridgeProducts.isNotEmpty) ...[
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text('' + fridgeProducts.length.toString() + ' products',
                              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                            FilledButton.tonalIcon(
                              onPressed: () {
                                Navigator.push(context, MaterialPageRoute(
                                  builder: (_) => RecipeSuggestionsScreen(suggestions: provider.suggestRecipesFromFridge()),
                                ));
                              },
                              icon: const Icon(Icons.auto_awesome, size: 18),
                              label: const Text('Create menu'),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 8),
                    ],
                    Expanded(
                      child: fridgeProducts.isEmpty
                          ? Center(
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(Icons.kitchen, size: 80, color: Colors.grey.shade300),
                                  const SizedBox(height: 16),
                                  Text('Fridge is empty', style: TextStyle(color: Colors.grey.shade500, fontSize: 18)),
                                  const SizedBox(height: 8),
                                  Text('Scan products or add manually', style: TextStyle(color: Colors.grey.shade400, fontSize: 13)),
                                ],
                              ),
                            )
                          : ListView.builder(
                              padding: const EdgeInsets.symmetric(horizontal: 16),
                              itemCount: fridgeProducts.length,
                              itemBuilder: (ctx, i) {
                                final product = fridgeProducts[i];
                                return Card(
                                  margin: const EdgeInsets.symmetric(vertical: 3),
                                  child: ListTile(
                                    leading: CircleAvatar(
                                      backgroundColor: Colors.green.shade50,
                                      child: Text(product.name[0], style: const TextStyle(fontWeight: FontWeight.bold)),
                                    ),
                                    title: Text(product.name),
                                    subtitle: Text('' + product.caloriesPer100g.toInt().toString() + ' kcal/100g'),
                                    trailing: IconButton(
                                      icon: const Icon(Icons.remove_circle_outline, color: Colors.red),
                                      onPressed: () => provider.removeFromFridge(product.id),
                                    ),
                                    onTap: () => _showProductInfo(context, product),
                                  ),
                                );
                              },
                            ),
                    ),
                  ],
                ),
        );
      },
    );
  }

  Future<void> _scanFridge() async {
    try {
      final image = await _imagePicker.pickImage(source: ImageSource.camera);
      if (image == null) return;
      setState(() => _isScanning = true);
      final result = await showDialog<List<String>>(context: context, builder: (ctx) => _MultiProductDialog());
      setState(() => _isScanning = false);
      if (result != null && result.isNotEmpty && mounted) {
        context.read<NutritionProvider>().addMultipleToFridge(result);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Added ' + result.length.toString() + ' products')),
        );
      }
    } catch (e) {
      setState(() => _isScanning = false);
    }
  }

  Future<void> _scanStore() async {
    try {
      final image = await _imagePicker.pickImage(source: ImageSource.camera);
      if (image == null) return;
      setState(() => _isScanning = true);
      final result = await showDialog<List<String>>(context: context, builder: (ctx) => _MultiProductDialog(title: 'Select store products'));
      setState(() => _isScanning = false);
      if (result != null && result.isNotEmpty && mounted) {
        context.read<NutritionProvider>().addMultipleToFridge(result);
        final suggestions = context.read<NutritionProvider>().suggestRecipesFromFridge();
        if (suggestions.isNotEmpty) {
          Navigator.push(context, MaterialPageRoute(builder: (_) => RecipeSuggestionsScreen(suggestions: suggestions)));
        }
      }
    } catch (e) {
      setState(() => _isScanning = false);
    }
  }

  void _showProductInfo(BuildContext context, Product product) {
    showModalBottomSheet(
      context: context,
      builder: (ctx) => Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(product.name, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Text(product.category, style: const TextStyle(color: Colors.grey)),
            const SizedBox(height: 16),
            Row(children: [
              _NutrientBadge('Kcal', '' + product.caloriesPer100g.toInt().toString(), Colors.red),
              const SizedBox(width: 8),
              _NutrientBadge('Protein', '' + product.proteinPer100g.toInt().toString() + 'g', Colors.blue),
              const SizedBox(width: 8),
              _NutrientBadge('Fat', '' + product.fatPer100g.toInt().toString() + 'g', Colors.orange),
              const SizedBox(width: 8),
              _NutrientBadge('Carbs', '' + product.carbsPer100g.toInt().toString() + 'g', Colors.brown),
            ]),
            const SizedBox(height: 16),
            FilledButton(
              onPressed: () { context.read<NutritionProvider>().removeFromFridge(product.id); Navigator.pop(ctx); },
              child: const Text('Remove from fridge'),
            ),
          ],
        ),
      ),
    );
  }
}

class _ActionCard extends StatelessWidget {
  final IconData icon; final String label; final VoidCallback onTap;
  const _ActionCard({required this.icon, required this.label, required this.onTap});
  @override
  Widget build(BuildContext context) {
    return Card(
      child: InkWell(
        onTap: onTap, borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(children: [
            Icon(icon, size: 40, color: Theme.of(context).colorScheme.primary),
            const SizedBox(height: 8),
            Text(label, textAlign: TextAlign.center, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
          ]),
        ),
      ),
    );
  }
}

class _NutrientBadge extends StatelessWidget {
  final String label; final String value; final Color color;
  const _NutrientBadge(this.label, this.value, this.color);
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(color: color.withOpacity(0.1), borderRadius: BorderRadius.circular(12), border: Border.all(color: color.withOpacity(0.3))),
      child: Column(children: [
        Text(value, style: TextStyle(fontWeight: FontWeight.bold, color: color, fontSize: 16)),
        Text(label, style: TextStyle(color: color, fontSize: 11)),
      ]),
    );
  }
}

class _MultiProductDialog extends StatefulWidget {
  final String title;
  const _MultiProductDialog({this.title = 'Select products'});
  @override
  State<_MultiProductDialog> createState() => _MultiProductDialogState();
}

class _MultiProductDialogState extends State<_MultiProductDialog> {
  final Set<String> _selected = {};
  final _searchCtrl = TextEditingController();
  List<Product> _products = ProductDatabase.all;

  @override
  void dispose() { _searchCtrl.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(widget.title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
                Text('' + _selected.length.toString() + ' selected', style: const TextStyle(color: Colors.grey)),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: TextField(
              controller: _searchCtrl,
              decoration: const InputDecoration(hintText: 'Search...', prefixIcon: Icon(Icons.search), isDense: true),
              onChanged: (q) => setState(() { _products = ProductDatabase.search(q); }),
            ),
          ),
          Flexible(
            child: ListView.builder(
              shrinkWrap: true, itemCount: _products.length,
              itemBuilder: (ctx, i) {
                final p = _products[i];
                return CheckboxListTile(
                  title: Text(p.name),
                  subtitle: Text('' + p.caloriesPer100g.toInt().toString() + ' kcal/100g'),
                  value: _selected.contains(p.id),
                  onChanged: (v) => setState(() { if (v == true) _selected.add(p.id); else _selected.remove(p.id); }),
                );
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
                const SizedBox(width: 8),
                FilledButton(onPressed: () => Navigator.pop(context, _selected.toList()), child: Text('Add (' + _selected.length.toString() + ')')),
              ],
            ),
          ),
        ],
      ),
    );
  }
}