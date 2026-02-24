import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:http/http.dart' as http;

import '../core/config/app_config.dart';
import '../core/config/hive_config.dart';

class GoldPriceService {
  static const String _cacheKey = 'gold_price_egp';
  static const String _updatedKey = 'gold_price_updated';
  static const String _baseUrl = 'https://www.goldapi.io/api/XAU/EGP';
  static const double _troyOunceToGram = 31.1035;

  Box get _box => Hive.box(HiveConfig.settingsBox);

  /// Returns gold price per gram in EGP.
  /// Cached for 24 hours.
  Future<double> fetchGoldPriceEGP() async {
    final cached = _getCachedPrice();
    if (cached != null) return cached;

    try {
      final response = await http.get(
        Uri.parse(_baseUrl),
        headers: {'x-access-token': AppConfig.goldApiKey},
      ).timeout(const Duration(seconds: 10));

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body) as Map<String, dynamic>;
        final perOunce = (data['price'] as num).toDouble();
        final perGram = perOunce / _troyOunceToGram;
        await _cachePrice(perGram);
        return perGram;
      }
    } catch (_) {}

    return getCachedPrice() ?? 0.0;
  }

  double? getCachedPrice() {
    return _box.get(_cacheKey) as double?;
  }

  DateTime? lastUpdateTime() {
    return _box.get(_updatedKey) as DateTime?;
  }

  double calculateGoldValue(double grams, double pricePerGram) =>
      grams * pricePerGram;

  /// Gram weights for common Egyptian gold karats
  double convertKaratToGram(double grams, int karat) {
    return grams * (karat / 24);
  }

  double? _getCachedPrice() {
    final updated = _box.get(_updatedKey) as DateTime?;
    if (updated == null) return null;
    if (DateTime.now().difference(updated).inHours < 24) {
      return _box.get(_cacheKey) as double?;
    }
    return null;
  }

  Future<void> _cachePrice(double price) async {
    await _box.put(_cacheKey, price);
    await _box.put(_updatedKey, DateTime.now());
  }
}

final goldPriceServiceProvider = Provider((_) => GoldPriceService());
