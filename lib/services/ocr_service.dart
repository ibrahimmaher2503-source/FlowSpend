import 'dart:io';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_mlkit_text_recognition/google_mlkit_text_recognition.dart';
import 'package:image_picker/image_picker.dart';

class OcrResult {
  final String rawText;
  final double? amount;
  final DateTime? date;
  final String? merchant;

  const OcrResult({
    required this.rawText,
    this.amount,
    this.date,
    this.merchant,
  });

  bool get hasAmount => amount != null && amount! > 0;

  @override
  String toString() =>
      'OcrResult(amount: $amount, date: $date, merchant: $merchant)';
}

class OcrService {
  final TextRecognizer _latinRecognizer = TextRecognizer(
    script: TextRecognitionScript.latin,
  );
  final TextRecognizer _arabicRecognizer = TextRecognizer(
    script: TextRecognitionScript.arabic,
  );
  final ImagePicker _picker = ImagePicker();

  Future<OcrResult?> scanFromCamera() async {
    final image = await _picker.pickImage(
      source: ImageSource.camera,
      imageQuality: 85,
    );
    if (image == null) return null;
    return _processImage(File(image.path));
  }

  Future<OcrResult?> scanFromGallery() async {
    final image = await _picker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 85,
    );
    if (image == null) return null;
    return _processImage(File(image.path));
  }

  Future<OcrResult?> scanFromFile(File file) => _processImage(file);

  Future<OcrResult?> _processImage(File imageFile) async {
    try {
      final inputImage = InputImage.fromFile(imageFile);

      // Dual-script recognition: process with both Latin and Arabic recognizers
      final latinResult = await _latinRecognizer.processImage(inputImage);
      final arabicResult = await _arabicRecognizer.processImage(inputImage);

      // Merge results - Arabic takes precedence for amount labels
      final mergedText = _mergeRecognitionResults(
        latinResult.text,
        arabicResult.text,
      );

      return OcrResult(
        rawText: mergedText,
        amount: _parseAmount(mergedText),
        date: _parseDate(mergedText),
        merchant: _parseMerchant(mergedText),
      );
    } catch (e) {
      return null;
    }
  }

  String _mergeRecognitionResults(String latinText, String arabicText) {
    // Simple merge strategy: combine both texts with newline
    // Arabic text often contains amount labels (الإجمالي, المبلغ)
    // Latin text often contains merchant names and English labels
    if (arabicText.trim().isEmpty) return latinText;
    if (latinText.trim().isEmpty) return arabicText;

    // Combine both, Arabic first (for amount detection priority)
    return '$arabicText\n$latinText';
  }

  double? _parseAmount(String text) {
    final patterns = [
      RegExp(r'Total[:\s]*([\d,]+\.?\d*)', caseSensitive: false),
      RegExp(r'Grand\s+Total[:\s]*([\d,]+\.?\d*)', caseSensitive: false),
      RegExp(r'الإجمالي[:\s]*([\d,]+\.?\d*)'),
      RegExp(r'المبلغ[:\s]*([\d,]+\.?\d*)'),
      RegExp(r'الاجمالى[:\s]*([\d,]+\.?\d*)'),
      RegExp(r'EGP\s*([\d,]+\.?\d*)', caseSensitive: false),
      RegExp(r'([\d,]+\.?\d*)\s*ج\.م'),
      RegExp(r'([\d,]+\.?\d*)\s*EGP', caseSensitive: false),
      RegExp(r'Amount[:\s]*([\d,]+\.?\d*)', caseSensitive: false),
    ];

    double? best;
    for (final p in patterns) {
      final match = p.firstMatch(text);
      if (match != null) {
        final val = double.tryParse(match.group(1)?.replaceAll(',', '') ?? '');
        if (val != null && (best == null || val > best)) best = val;
      }
    }
    return best;
  }

  DateTime? _parseDate(String text) {
    final patterns = [
      // DD/MM/YYYY or DD-MM-YYYY
      RegExp(r'(\d{1,2})[/\-](\d{1,2})[/\-](\d{2,4})'),
      // YYYY/MM/DD
      RegExp(r'(\d{4})[/\-](\d{1,2})[/\-](\d{1,2})'),
    ];

    for (final p in patterns) {
      final m = p.firstMatch(text);
      if (m != null) {
        try {
          final g1 = m.group(1) ?? '';
          final g2 = m.group(2) ?? '';
          final g3 = m.group(3) ?? '';

          if (g1.length == 4) {
            // YYYY-MM-DD
            return DateTime.parse('$g1-$g2-${g3.padLeft(2, '0')}');
          }
          final year = g3.length == 2 ? '20$g3' : g3;
          return DateTime.parse(
              '$year-${g2.padLeft(2, '0')}-${g1.padLeft(2, '0')}',);
        } catch (_) {}
      }
    }
    return null;
  }

  String? _parseMerchant(String text) {
    // Take first non-empty line that looks like a business name (>3 chars, no digits only)
    final lines = text
        .split('\n')
        .map((l) => l.trim())
        .where((l) => l.length > 3)
        .where((l) => !RegExp(r'^\d+[\d.,\s]*$').hasMatch(l))
        .toList();
    return lines.firstOrNull;
  }

  List<Map<String, dynamic>> _parseLineItems(String text) {
    // Extract line items from receipt text
    // Looks for patterns like: "Item Name 50.00" or "Product 3 x 15.00"
    final items = <Map<String, dynamic>>[];
    final lines = text.split('\n').map((l) => l.trim()).where((l) => l.isNotEmpty);

    for (final line in lines) {
      // Pattern: item name followed by price
      // Example: "Milk 50" or "Bread 25.00" or "Chicken 3 x 45"
      final itemPattern = RegExp(
        r'^(.+?)\s+(\d+)\s*[xX×]\s*([\d,]+\.?\d*)|^(.+?)\s+([\d,]+\.?\d*)$',
      );

      final match = itemPattern.firstMatch(line);
      if (match != null) {
        String? name;
        double? price;
        int? quantity;

        if (match.group(1) != null) {
          // Quantity pattern matched (e.g., "3 x 45")
          name = match.group(1)?.trim();
          quantity = int.tryParse(match.group(2) ?? '');
          price = double.tryParse(
            match.group(3)?.replaceAll(',', '') ?? '',
          );
        } else {
          // Simple pattern matched (e.g., "Item 50")
          name = match.group(4)?.trim();
          price = double.tryParse(
            match.group(5)?.replaceAll(',', '') ?? '',
          );
          quantity = 1;
        }

        if (name != null && price != null && price > 0) {
          items.add({
            'name': name,
            'price': price,
            'quantity': quantity ?? 1,
          });
        }
      }
    }

    return items;
  }

  void dispose() {
    _latinRecognizer.close();
    _arabicRecognizer.close();
  }
}

final ocrServiceProvider = Provider((_) => OcrService());
