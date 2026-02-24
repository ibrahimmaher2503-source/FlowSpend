import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:http/http.dart' as http;

import '../core/config/hive_config.dart';

class ExchangeRates {
  final double usd;
  final double eur;
  final double sar;
  final double gbp;
  final DateTime updatedAt;

  const ExchangeRates({
    required this.usd,
    required this.eur,
    required this.sar,
    required this.gbp,
    required this.updatedAt,
  });

  /// Convert [amount] from [currencyCode] to EGP
  double toEGP(double amount, String currencyCode) {
    return switch (currencyCode.toUpperCase()) {
      'USD' => amount * usd,
      'EUR' => amount * eur,
      'SAR' => amount * sar,
      'GBP' => amount * gbp,
      'EGP' => amount,
      _ => amount,
    };
  }

  Map<String, double> get allRates => {
        'USD': usd,
        'EUR': eur,
        'SAR': sar,
        'GBP': gbp,
      };
}

class ExchangeRateService {
  static const String _cacheKey = 'exchange_rates';
  static const String _updatedKey = 'exchange_rates_updated';
  // Free tier: exchangerate-api.com open endpoint (no key needed for EGP base)
  static const String _baseUrl = 'https://open.er-api.com/v6/latest/EGP';

  Box get _box => Hive.box(HiveConfig.settingsBox);

  /// Fetch latest EGP exchange rates. Cached for 24h.
  Future<ExchangeRates?> fetchRates() async {
    final cached = _getCached();
    if (cached != null) return cached;

    try {
      final response = await http
          .get(Uri.parse(_baseUrl))
          .timeout(const Duration(seconds: 10));

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body) as Map<String, dynamic>;
        final rates = data['rates'] as Map<String, dynamic>;

        // Rates are EGP/X — we want X/EGP (how many EGP per 1 foreign unit)
        // EGP is base so rates['USD'] = EGP per 1 USD
        final result = ExchangeRates(
          usd: (rates['USD'] as num?)?.toDouble() ?? 0,
          eur: (rates['EUR'] as num?)?.toDouble() ?? 0,
          sar: (rates['SAR'] as num?)?.toDouble() ?? 0,
          gbp: (rates['GBP'] as num?)?.toDouble() ?? 0,
          updatedAt: DateTime.now(),
        );

        await _cache(result);
        return result;
      }
    } catch (_) {}

    return _getCached();
  }

  ExchangeRates? getCachedRates() => _getCached();

  ExchangeRates? _getCached() {
    final updated = _box.get(_updatedKey) as DateTime?;
    if (updated == null) return null;
    if (DateTime.now().difference(updated).inHours >= 24) return null;

    final raw = _box.get(_cacheKey) as Map?;
    if (raw == null) return null;
    return ExchangeRates(
      usd: (raw['usd'] as num?)?.toDouble() ?? 0,
      eur: (raw['eur'] as num?)?.toDouble() ?? 0,
      sar: (raw['sar'] as num?)?.toDouble() ?? 0,
      gbp: (raw['gbp'] as num?)?.toDouble() ?? 0,
      updatedAt: updated,
    );
  }

  Future<void> _cache(ExchangeRates rates) async {
    await _box.put(_cacheKey, {
      'usd': rates.usd,
      'eur': rates.eur,
      'sar': rates.sar,
      'gbp': rates.gbp,
    });
    await _box.put(_updatedKey, rates.updatedAt);
  }
}

final exchangeRateServiceProvider = Provider((_) => ExchangeRateService());
