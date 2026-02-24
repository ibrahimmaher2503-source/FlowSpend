import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:telephony/telephony.dart';
import 'package:uuid/uuid.dart';

import '../data/models/transaction_model.dart';
import '../core/enums/transaction_type.dart';
import '../core/enums/transaction_source.dart';

class SmsParseResult {
  final double amount;
  final String? merchant;
  final String bank;
  final String rawBody;
  final DateTime date;

  const SmsParseResult({
    required this.amount,
    required this.bank,
    required this.rawBody,
    required this.date,
    this.merchant,
  });
}

class SmsParserService {
  static final _telephony = Telephony.instance;

  // Amount extraction patterns per bank
  static final _patterns = <String, List<RegExp>>{
    'CIB': [
      RegExp(r'debited\s+EGP\s*([\d,]+\.?\d*)', caseSensitive: false),
      RegExp(r'EGP\s*([\d,]+\.?\d*)\s*has been deducted', caseSensitive: false),
      RegExp(r'amount:\s*EGP\s*([\d,]+\.?\d*)', caseSensitive: false),
    ],
    'BanqueMisr': [
      RegExp(r'تم خصم\s*([\d,]+\.?\d*)\s*جنيه'),
      RegExp(r'بقيمة\s*([\d,]+\.?\d*)\s*ج'),
      RegExp(r'مبلغ\s*([\d,]+\.?\d*)\s*ج'),
    ],
    'NBE': [
      RegExp(r'([\d,]+\.?\d*)\s*EGP has been withdrawn', caseSensitive: false),
      RegExp(r'تم السحب\s*([\d,]+\.?\d*)'),
      RegExp(r'deducted\s+EGP\s*([\d,]+\.?\d*)', caseSensitive: false),
    ],
    'VodafoneCash': [
      RegExp(r'تم تحويل\s*([\d,]+)\s*جنيه'),
      RegExp(r'تم دفع\s*([\d,]+)\s*جنيه'),
      RegExp(r'Paid\s+EGP\s*([\d,]+)', caseSensitive: false),
    ],
    'Instapay': [
      RegExp(r'Amount:\s*([\d,]+\.?\d*)\s*EGP', caseSensitive: false),
      RegExp(r'EGP\s*([\d,]+\.?\d*)\s*sent', caseSensitive: false),
      RegExp(r'transferred\s+EGP\s*([\d,]+\.?\d*)', caseSensitive: false),
    ],
    'EtisalatCash': [
      RegExp(r'تم خصم\s*([\d,]+)\s*ج\.م'),
      RegExp(r'دفع\s*([\d,]+)\s*ج'),
    ],
    'Aman': [
      RegExp(r'([\d,]+\.?\d*)\s*EGP\s*deducted', caseSensitive: false),
      RegExp(r'تم دفع\s*([\d,]+)\s*جنيه'),
    ],
    'AlexBank': [
      RegExp(r'debited\s+([\d,]+\.?\d*)\s*EGP', caseSensitive: false),
    ],
    'QNB': [
      RegExp(r'EGP\s*([\d,]+\.?\d*)\s*deducted', caseSensitive: false),
    ],
    'HSBC': [
      RegExp(r'EGP\s*([\d,]+\.?\d*)\s*has been charged', caseSensitive: false),
    ],
  };

  static final _merchantPatterns = [
    RegExp(r'at\s+([A-Za-z0-9\s]+?)(?:\s+on|\s+for|\s*$)',
        caseSensitive: false,),
    RegExp(r'لـ\s+(.+?)(?:\s+بتاريخ|$)'),
    RegExp(r'Merchant:\s*(.+?)(?:\n|$)', caseSensitive: false),
    RegExp(r'from\s+([A-Za-z0-9\s]+?)(?:\s+on|\s*\.|\s*$)',
        caseSensitive: false,),
  ];

  Future<bool> requestPermission() async {
    return await _telephony.requestPhoneAndSmsPermissions ?? false;
  }

  Future<List<SmsMessage>> fetchRecentSms({int maxCount = 50}) async {
    final since = DateTime.now().subtract(const Duration(hours: 24));
    try {
      return await _telephony.getInboxSms(
        columns: [SmsColumn.ADDRESS, SmsColumn.BODY, SmsColumn.DATE],
        filter: SmsFilter.where(SmsColumn.DATE)
            .greaterThan(since.millisecondsSinceEpoch.toString()),
        sortOrder: [OrderBy(SmsColumn.DATE, sort: Sort.DESC)],
      );
    } catch (_) {
      return [];
    }
  }

  SmsParseResult? parseSms(SmsMessage sms) {
    final body = sms.body ?? '';
    final address = sms.address ?? '';

    final bank = _detectBank(address, body);
    if (bank == null) return null;

    final amount = _extractAmount(body, bank);
    if (amount == null || amount <= 0) return null;

    final merchant = _extractMerchant(body);
    final date = sms.date != null
        ? DateTime.fromMillisecondsSinceEpoch(sms.date!)
        : DateTime.now();

    return SmsParseResult(
      amount: amount,
      bank: bank,
      merchant: merchant,
      rawBody: body,
      date: date,
    );
  }

  TransactionModel? toTransaction(SmsParseResult result, String userId) {
    return TransactionModel(
      id: const Uuid().v4(),
      userId: userId,
      amount: result.amount,
      type: TransactionType.expense,
      description: result.merchant ?? result.bank,
      date: result.date,
      source: TransactionSource.sms,
      rawSms: result.rawBody,
    );
  }

  String? _detectBank(String address, String body) {
    final combined = '${address.toLowerCase()} ${body.toLowerCase()}';
    if (combined.contains('cib')) return 'CIB';
    if (combined.contains('banque misr') || combined.contains('بنك مصر')) {
      return 'BanqueMisr';
    }
    if (combined.contains('nbe') || combined.contains('البنك الأهلي')) {
      return 'NBE';
    }
    if (combined.contains('vodafone cash') ||
        combined.contains('فودافون كاش')) {
      return 'VodafoneCash';
    }
    if (combined.contains('instapay')) return 'Instapay';
    if (combined.contains('etisalat')) return 'EtisalatCash';
    if (combined.contains('aman') || combined.contains('أمان')) return 'Aman';
    if (combined.contains('alexbank') || combined.contains('alex bank')) {
      return 'AlexBank';
    }
    if (combined.contains('qnb')) return 'QNB';
    if (combined.contains('hsbc')) return 'HSBC';
    return null;
  }

  double? _extractAmount(String body, String bank) {
    final patterns = _patterns[bank] ?? [];
    for (final pattern in patterns) {
      final match = pattern.firstMatch(body);
      if (match != null) {
        final raw = match.group(1)?.replaceAll(',', '');
        final val = double.tryParse(raw ?? '');
        if (val != null && val > 0) return val;
      }
    }
    return null;
  }

  String? _extractMerchant(String body) {
    for (final pattern in _merchantPatterns) {
      final match = pattern.firstMatch(body);
      if (match != null) return match.group(1)?.trim();
    }
    return null;
  }
}

final smsParserProvider = Provider((ref) => SmsParserService());
