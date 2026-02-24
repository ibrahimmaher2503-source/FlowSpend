import 'dart:convert';
import 'package:google_generative_ai/google_generative_ai.dart';

import '../../models/transaction_model.dart';

/// Wraps Gemini API calls for AI-powered insights.
/// Prompt templates are in Arabic to match the FlowSpend market.
class AiRemoteDs {
  final GenerativeModel _model;

  AiRemoteDs(this._model);

  /// Generates a monthly financial insights narrative in Arabic.
  Future<String> getMonthlyInsights({
    required String month,
    required Map<String, dynamic> summary,
    required List<Map<String, dynamic>> categoryBreakdown,
  }) async {
    final prompt = '''
أنت مستشار مالي لمستخدم مصري. بناءً على بيانات شهر $month:

ملخص الشهر:
- إجمالي الدخل: ${summary['total_income'] ?? 0} ج.م
- إجمالي المصروفات: ${summary['total_expenses'] ?? 0} ج.م
- المدخرات: ${summary['savings'] ?? 0} ج.م

أعلى 5 فئات مصروفات:
${categoryBreakdown.take(5).map((c) => '- ${c['category_name']}: ${c['spent']} ج.م').join('\n')}

اكتب تحليلاً ماليًا مختصراً (3-4 جمل بالعربية) مع نصيحة عملية واحدة.
    '''
        .trim();

    final response = await _model.generateContent([Content.text(prompt)]);
    return response.text ?? 'لا يوجد تحليل متاح حالياً.';
  }

  /// Answers "can I afford this?" based on current month spending.
  Future<String> canAffordAnalysis({
    required String item,
    required double price,
    required Map<String, dynamic> summary,
    required double monthlyLimit,
  }) async {
    final spent = (summary['total_expenses'] as num?)?.toDouble() ?? 0.0;
    final remaining = monthlyLimit - spent;

    final prompt = '''
مستخدم مصري عنده ميزانية شهرية $monthlyLimit ج.م.
صرف لحد دلوقتي $spent ج.م ومعاه $remaining ج.م متبقية.
عايز يشتري "$item" بسعر $price ج.م.

هل ينصح بالشراء دلوقتي؟ أجب بـ:
1. نعم/لا/ربما
2. سبب واحد مختصر بالعربية
3. نصيحة بديلة لو لازم
    '''
        .trim();

    final response = await _model.generateContent([Content.text(prompt)]);
    return response.text ?? 'لا يمكن التحليل الآن.';
  }

  /// Extracts and judges a receipt from a base64-encoded image.
  Future<String> judgeReceipt({
    required String imageBase64,
  }) async {
    final bytes = base64Decode(imageBase64);
    final prompt = '''
انظر لصورة الفاتورة دي وقولي:
1. المبلغ الإجمالي
2. اسم المحل / المورد
3. تصنيف مقترح (أكل، مواصلات، صحة... إلخ)
4. هل المبلغ معقول للسوق المصري؟ (نعم/مبالغ فيه/رخيص)

أجب بالعربية في 4 نقاط واضحة.
    '''
        .trim();

    final response = await _model.generateContent([
      Content.multi([
        TextPart(prompt),
        DataPart('image/jpeg', bytes),
      ]),
    ]);
    return response.text ?? 'لم يتم التعرف على الفاتورة.';
  }

  /// Generates a Spotify Wrapped-style monthly recap in Arabic.
  Future<String> generateMonthlyRecap({
    required String month,
    required Map<String, dynamic> summary,
    required List<Map<String, dynamic>> categoryBreakdown,
    required List<TransactionModel> topTransactions,
  }) async {
    final topStr = topTransactions
        .take(3)
        .map((t) => '- ${t.description ?? 'بدون وصف'}: ${t.amount} ج.م')
        .join('\n');

    final prompt = '''
اعمل ملخص شهر $month بأسلوب ممتع وغير رسمي (زي Spotify Wrapped) بالعربية المصرية.

البيانات:
- دخل: ${summary['total_income'] ?? 0} ج.م
- مصروفات: ${summary['total_expenses'] ?? 0} ج.م
- مدخرات: ${summary['savings'] ?? 0} ج.م
- أكتر فئة صرف: ${categoryBreakdown.isNotEmpty ? categoryBreakdown.first['category_name'] : 'لا يوجد'}

أكبر 3 مصروفات:
$topStr

اكتب ملخصاً ممتعاً في 5-6 جمل بالعربية المصرية. استخدم إيموجي. اجعله محفزاً.
    '''
        .trim();

    final response = await _model.generateContent([Content.text(prompt)]);
    return response.text ?? 'لا يوجد ملخص متاح.';
  }
}
