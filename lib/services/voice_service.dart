import 'dart:developer' as developer;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:speech_to_text/speech_recognition_result.dart';
import 'package:speech_to_text/speech_to_text.dart';

class VoiceParseResult {
  final double amount;
  final String? description;
  final String? categoryHint;

  const VoiceParseResult({
    required this.amount,
    this.description,
    this.categoryHint,
  });

  bool get hasAmount => amount > 0;

  @override
  String toString() =>
      'VoiceParseResult(amount: $amount, description: $description, categoryHint: $categoryHint)';
}

class VoiceService {
  final SpeechToText _speech = SpeechToText();
  bool _isInitialized = false;

  Future<bool> init() async {
    _isInitialized = await _speech.initialize(
      onError: (e) => developer.log('Voice error: $e', error: e),
      onStatus: (s) => developer.log('Voice status: $s'),
    );
    return _isInitialized;
  }

  bool get isAvailable => _isInitialized;
  bool get isListening => _speech.isListening;

  Future<void> startListening({
    required void Function(String text) onResult,
    void Function()? onDone,
  }) async {
    if (!_isInitialized) await init();
    await _speech.listen(
      onResult: (SpeechRecognitionResult r) {
        if (r.finalResult) onResult(r.recognizedWords);
      },
      localeId: 'ar_EG',
      listenFor: const Duration(seconds: 10),
      pauseFor: const Duration(seconds: 2),
    );
  }

  Future<void> stopListening() => _speech.stop();

  VoiceParseResult parseVoiceInput(String text) {
    final normalized = _normalizeNumbers(text.trim());

    // Patterns: «صرفت 150 على أكل», «دفعت 200 في كارفور», «اشتريت إيفون بـ 15000»
    final patterns = [
      RegExp(r'(?:صرفت|دفعت)\s+([\d.]+)\s+(?:على|في|لـ|بـ|ب)\s+(.+)$'),
      RegExp(r'(?:اشتريت)\s+(.+)\s+بـ?\s*([\d.]+)$'),
      RegExp(r'(?:صرفت|دفعت)\s+([\d.]+)\s+(.+)$'),
      RegExp(r'([\d.]+)\s+(?:على|في)\s+(.+)$'),
    ];

    for (int i = 0; i < patterns.length; i++) {
      final match = patterns[i].firstMatch(normalized);
      if (match != null) {
        if (i == 1) {
          // «اشتريت X بـ Y» — groups flipped
          return VoiceParseResult(
            amount: double.tryParse(match.group(2) ?? '') ?? 0,
            description: match.group(1)?.trim(),
            categoryHint: _inferCategory(match.group(1) ?? ''),
          );
        }
        return VoiceParseResult(
          amount: double.tryParse(match.group(1) ?? '') ?? 0,
          description: match.group(2)?.trim(),
          categoryHint: _inferCategory(match.group(2) ?? ''),
        );
      }
    }

    // Fallback: extract any number found
    final anyNumber = RegExp(r'([\d.]+)').firstMatch(normalized);
    return VoiceParseResult(
      amount: double.tryParse(anyNumber?.group(1) ?? '') ?? 0,
      description: text,
    );
  }

  String _normalizeNumbers(String text) {
    // Convert Arabic-Indic digits (٠١٢...) to Western digits
    var result = text;
    const arabicDigits = ['٠', '١', '٢', '٣', '٤', '٥', '٦', '٧', '٨', '٩'];
    for (int i = 0; i < arabicDigits.length; i++) {
      result = result.replaceAll(arabicDigits[i], '$i');
    }

    // Convert Egyptian Arabic number words to digits
    final wordMap = <String, String>{
      'واحد': '1',
      'اتنين': '2',
      'تلاتة': '3',
      'أربعة': '4',
      'خمسة': '5',
      'ستة': '6',
      'سبعة': '7',
      'تمانية': '8',
      'تسعة': '9',
      'عشرة': '10',
      'عشرين': '20',
      'تلاتين': '30',
      'أربعين': '40',
      'خمسين': '50',
      'ستين': '60',
      'سبعين': '70',
      'تمانين': '80',
      'تسعين': '90',
      'مية': '100',
      'ميتين': '200',
      'تلتمية': '300',
      'أربعمية': '400',
      'خمسمية': '500',
      'ستمية': '600',
      'سبعمية': '700',
      'تمانمية': '800',
      'تسعمية': '900',
      'ألف': '1000',
      'ألفين': '2000',
      'خمستلاف': '5000',
      'عشرتلاف': '10000',
    };

    wordMap.forEach((word, digit) {
      result = result.replaceAll(word, digit);
    });

    return result;
  }

  String? _inferCategory(String description) {
    final lower = description.toLowerCase();
    if (lower.contains('أكل') ||
        lower.contains('طعام') ||
        lower.contains('فول') ||
        lower.contains('كشري') ||
        lower.contains('مطعم')) {
      return 'أكل برا';
    }
    if (lower.contains('أوردر') ||
        lower.contains('ديليفري') ||
        lower.contains('delivery')) {
      return 'أوردر';
    }
    if (lower.contains('سوبر') ||
        lower.contains('كارفور') ||
        lower.contains('بقالة') ||
        lower.contains('جمعية')) {
      return 'سوبرماركت';
    }
    if (lower.contains('أوبر') ||
        lower.contains('إنديرف') ||
        lower.contains('تاكسي') ||
        lower.contains('مواصلات')) {
      return 'مواصلات';
    }
    if (lower.contains('بنزين') || lower.contains('وقود')) return 'بنزين';
    if (lower.contains('دكتور') ||
        lower.contains('دواء') ||
        lower.contains('صيدلية')) {
      return 'صحة';
    }
    if (lower.contains('فاتورة') ||
        lower.contains('كهربا') ||
        lower.contains('مياه') ||
        lower.contains('غاز')) {
      return 'فواتير';
    }
    if (lower.contains('موبايل') ||
        lower.contains('ساعة') ||
        lower.contains('لابتوب')) {
      return 'إلكترونيات';
    }
    return null;
  }
}

final voiceServiceProvider = Provider((_) => VoiceService());
