import 'dart:io';
import 'package:image_picker/image_picker.dart';
import 'package:google_mlkit_image_labeling/google_mlkit_image_labeling.dart';
import '../models/product.dart';
import '../data/product_database.dart';

class AIService {
  static final AIService _instance = AIService._();
  factory AIService() => _instance;
  AIService._();

  /// Recognizes a food product from a photo.
  ///
  /// Uses Google ML Kit Image Labeling (base model).  The labels returned by
  /// the base model are generic nouns ("Apple", "Banana", "Bread", etc.),
  /// not dish names.  Each label is then matched against the local product
  /// database via [ProductDatabase.matchLabel].
  ///
  /// The result list is de-duplicated and sorted with the highest-confidence
  /// labels first.
  Future<RecognitionResult> recognizeFood(XFile image) async {
    try {
      final inputImage = InputImage.fromFilePath(image.path);
      final labeler = ImageLabeler(
          options: ImageLabelerOptions(confidenceThreshold: 0.6));
      final labels = await labeler.processImage(inputImage);
      labeler.close();

      final seen = <String>{};
      final products = <Product>[];

      // Sort labels by confidence (descending) so the most confident matches
      // appear first in the list.
      final sorted = List<ImageLabel>.from(labels)
        ..sort((a, b) => b.confidence.compareTo(a.confidence));

      for (final label in sorted) {
        final matches = ProductDatabase.matchLabel(label.label);
        for (final p in matches) {
          if (seen.add(p.id)) products.add(p);
        }
      }

      // If nothing matched, fall back to the full database so the user can
      // still pick manually.
      if (products.isEmpty) {
        return RecognitionResult(
          product: null,
          possibleMatches: ProductDatabase.all,
          confidence: 0,
        );
      }

      return RecognitionResult(
        product: null,
        possibleMatches: products,
        confidence:
            labels.isNotEmpty ? labels.first.confidence : 0,
      );
    } catch (_) {
      // On error (e.g. no internet, model not loaded, platform channel
      // failure) fall back to the full database.
      return RecognitionResult(
        product: null,
        possibleMatches: ProductDatabase.all,
        confidence: 0,
      );
    }
  }

  /// Estimate portion size from image (with reference object)
  Future<double?> estimatePortionSize(XFile image) async {
    // TODO: Implement portion size estimation
    return null;
  }

  /// Analyze a fridge/storage photo, return list of detected products
  Future<List<Product>> detectProductsInFridge(XFile image) async {
    try {
      final inputImage = InputImage.fromFilePath(image.path);
      final labeler = ImageLabeler(
          options: ImageLabelerOptions(confidenceThreshold: 0.5));
      final labels = await labeler.processImage(inputImage);
      labeler.close();

      final seen = <String>{};
      final products = <Product>[];

      for (final label in labels) {
        final matches = ProductDatabase.matchLabel(label.label);
        for (final p in matches) {
          if (seen.add(p.id)) products.add(p);
        }
      }

      return products;
    } catch (_) {
      return [];
    }
  }

  /// Analyze a store shelf photo, return list of detected products
  Future<List<Product>> detectProductsInStore(XFile image) async {
    return detectProductsInFridge(image);
  }
}

class RecognitionResult {
  final Product? product;
  final List<Product> possibleMatches;
  final double confidence; // 0-1
  final double? estimatedGrams;

  RecognitionResult({
    this.product,
    this.possibleMatches = const [],
    this.confidence = 0,
    this.estimatedGrams,
  });
}