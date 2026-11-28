import 'dart:io';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:image_picker/image_picker.dart';
import 'package:uuid/uuid.dart';
import '../models/food_entry.dart';
import '../models/product.dart';
import '../data/product_database.dart';
import '../providers/nutrition_provider.dart';
import '../services/ai_service.dart';

class AddFoodScreen extends StatefulWidget {
  final bool useCamera;
  final bool searchMode;
  const AddFoodScreen({super.key, this.useCamera = false, this.searchMode = false});

  @override
  State<AddFoodScreen> createState() => _AddFoodScreenState();
}

class _AddFoodScreenState extends State<AddFoodScreen> {
  final _imagePicker = ImagePicker();
  final _aiService = AIService();
  final _uuid = const Uuid();
  final _gramsCtrl = TextEditingController(text: '100');
  final _searchCtrl = TextEditingController();

  XFile? _image;
  Product? _selectedProduct;
  List<Product> _searchResults = [];
  String _mealType = 'lunch';
  bool _isAnalyzing = false;

  @override
  void initState() {
    super.initState();
    if (widget.searchMode) {
      _searchResults = ProductDatabase.all;
    } else if (widget.useCamera) {
      _pickImage(true);
    } else {
      _pickImage(false);
    }
  }

  @override
  void dispose() {
    _gramsCtrl.dispose();
    _searchCtrl.dispose();
    super.dispose();
  }

  Future<void> _pickImage(bool useCamera) async {
    try {
      final source = useCamera ? ImageSource.camera : ImageSource.gallery;
      final image = await _imagePicker.pickImage(source: source, maxWidth: 1024);
      if (image == null) {
        if (mounted && !widget.searchMode) Navigator.pop(context);
        return;
      }

      setState(() {
        _image = image;
        _isAnalyzing = true;
      });

      // Распознавание на устройстве пока не реализовано (см. AIService),
      // поэтому результатом является список кандидатов для ручного выбора.
      // Без этой строки _searchResults остаётся пустым и на экране всегда
      // показывалось "Ничего не найдено".
      final result = await _aiService.recognizeFood(image);
      if (!mounted) return;
      setState(() {
        _searchResults = result.possibleMatches;
        _selectedProduct = result.product;
        _isAnalyzing = false;
      });
    } catch (e) {
      if (mounted) {
        setState(() => _isAnalyzing = false);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Ошибка: $e')),
        );
      }
    }
  }

  void _searchProducts(String query) {
    setState(() {
      _searchResults = ProductDatabase.search(query);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.searchMode ? 'Поиск продукта' : 'Добавить продукт')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Image preview
          if (_image != null) ...[
            ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: Image.file(File(_image!.path), height: 200, fit: BoxFit.cover, width: double.infinity),
            ),
            const SizedBox(height: 16),
          ],

          if (_isAnalyzing)
            const Center(child: Column(
              children: [
                CircularProgressIndicator(),
                SizedBox(height: 12),
                Text('Анализ изображения...'),
              ],
            )),

          // Search
          if (widget.searchMode || _image != null) ...[
            TextField(
              controller: _searchCtrl,
              decoration: InputDecoration(
                labelText: 'Поиск продукта',
                prefixIcon: const Icon(Icons.search),
                suffixIcon: _searchCtrl.text.isNotEmpty
                    ? IconButton(
                        icon: const Icon(Icons.clear),
                        onPressed: () {
                          _searchCtrl.clear();
                          _searchProducts('');
                        },
                      )
                    : null,
              ),
              onChanged: _searchProducts,
            ),
            const SizedBox(height: 12),

            // Categories filter
            SizedBox(
              height: 40,
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: [
                  _CategoryChip('Все', null, _searchCtrl.text.isEmpty, () {
                    _searchCtrl.clear();
                    _searchProducts('');
                  }),
                  ...ProductDatabase.categories.map((cat) => _CategoryChip(
                    cat, cat, _searchResults.every((p) => p.category == cat),
                    () {
                      _searchCtrl.text = cat;
                      _searchProducts(cat);
                    },
                  )),
                ],
              ),
            ),
            const SizedBox(height: 12),

            // Product list
            if (_searchResults.isNotEmpty)
              ..._searchResults.map((product) => Card(
                margin: const EdgeInsets.symmetric(vertical: 3),
                child: ListTile(
                  leading: CircleAvatar(
                    backgroundColor: Colors.green.shade50,
                    child: Text(product.name.substring(0, 1), style: const TextStyle(fontWeight: FontWeight.bold)),
                  ),
                  title: Text(product.name),
                  subtitle: Text('${product.caloriesPer100g.toInt()} ккал/100г • ${product.category}'),
                  trailing: _selectedProduct?.id == product.id
                      ? const Icon(Icons.check_circle, color: Colors.green)
                      : null,
                  onTap: () => setState(() => _selectedProduct = product),
                ),
              ))
            else
              const Center(child: Padding(
                padding: EdgeInsets.all(32),
                child: Text('Ничего не найдено'),
              )),
          ],

          // Selection and grams
          if (_selectedProduct != null) ...[
            const SizedBox(height: 16),
            Card(
              color: Theme.of(context).colorScheme.primaryContainer,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        const Icon(Icons.check_circle, color: Colors.green),
                        const SizedBox(width: 8),
                        Text('Выбран: ${_selectedProduct!.name}',
                          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Text('${_selectedProduct!.caloriesPer100g.toInt()} ккал/100г'),
                    Text('Б:${_selectedProduct!.proteinPer100g.toInt()} Ж:${_selectedProduct!.fatPer100g.toInt()} У:${_selectedProduct!.carbsPer100g.toInt()} /100г'),
                    if (_selectedProduct!.servingName != null)
                      Text('Типичная порция: ${_selectedProduct!.servingSize!.toInt()}г (${_selectedProduct!.servingName})',
                        style: const TextStyle(fontSize: 12, color: Colors.grey)),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),

            Row(
              children: [
                const Text('Вес (граммы):', style: TextStyle(fontWeight: FontWeight.bold)),
                const SizedBox(width: 16),
                SizedBox(
                  width: 120,
                  child: TextField(
                    controller: _gramsCtrl,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(
                      border: OutlineInputBorder(),
                      isDense: true,
                    ),
                  ),
                ),
                if (_selectedProduct!.servingSize != null) ...[
                  const SizedBox(width: 8),
                  TextButton(
                    onPressed: () => _gramsCtrl.text = _selectedProduct!.servingSize!.toInt().toString(),
                    child: const Text('Порция'),
                  ),
                ],
              ],
            ),
            const SizedBox(height: 16),

            // Meal type
            DropdownButtonFormField<String>(
              value: _mealType,
              decoration: const InputDecoration(labelText: 'Приём пищи', prefixIcon: Icon(Icons.restaurant_menu)),
              items: const [
                DropdownMenuItem(value: 'breakfast', child: Text('🌅 Завтрак')),
                DropdownMenuItem(value: 'lunch', child: Text('☀️ Обед')),
                DropdownMenuItem(value: 'dinner', child: Text('🌙 Ужин')),
                DropdownMenuItem(value: 'snack', child: Text('🍪 Перекус')),
              ],
              onChanged: (v) => setState(() => _mealType = v!),
            ),
            const SizedBox(height: 24),

            // Preview
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    const Text('Итого:', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                    const SizedBox(height: 8),
                    Text('Калории: ${_selectedProduct!.caloriesFor((double.tryParse(_gramsCtrl.text) ?? 0)).toInt()} ккал',
                      style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 4),
                    Text('Белки: ${_selectedProduct!.proteinFor((double.tryParse(_gramsCtrl.text) ?? 0)).toInt()}г • '
                        'Жиры: ${_selectedProduct!.fatFor((double.tryParse(_gramsCtrl.text) ?? 0)).toInt()}г • '
                        'Углеводы: ${_selectedProduct!.carbsFor((double.tryParse(_gramsCtrl.text) ?? 0)).toInt()}г'),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),

            FilledButton.icon(
              onPressed: _addEntry,
              icon: const Icon(Icons.add),
              label: const Text('Добавить'),
              style: FilledButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 16),
                textStyle: const TextStyle(fontSize: 16),
              ),
            ),
          ],
        ],
      ),
    );
  }

  void _addEntry() {
    final grams = double.tryParse(_gramsCtrl.text) ?? 100;
    final entry = FoodEntry(
      id: _uuid.v4(),
      productId: _selectedProduct!.id,
      productName: _selectedProduct!.name,
      grams: grams,
      timestamp: DateTime.now(),
      mealType: _mealType,
      photoPath: _image?.path,
      product: _selectedProduct,
    );

    context.read<NutritionProvider>().addEntry(entry);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('${_selectedProduct!.name} — ${entry.calories.toInt()} ккал добавлено')),
    );
    Navigator.pop(context);
  }
}

class _CategoryChip extends StatelessWidget {
  final String label;
  final String? category;
  final bool isSelected;
  final VoidCallback onTap;

  const _CategoryChip(this.label, this.category, this.isSelected, this.onTap);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 8),
      child: FilterChip(
        label: Text(label),
        selected: isSelected,
        onSelected: (_) => onTap(),
      ),
    );
  }
}
