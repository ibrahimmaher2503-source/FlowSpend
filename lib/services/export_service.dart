import 'dart:io';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:path_provider/path_provider.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:share_plus/share_plus.dart';

import '../data/models/profile_model.dart';
import '../data/models/transaction_model.dart';

class ExportService {
  Future<File> exportToPdf({
    required List<TransactionModel> transactions,
    required DateTime from,
    required DateTime to,
    required ProfileModel profile,
  }) async {
    final pdf = pw.Document();

    final income = transactions
        .where((t) => t.type.name == 'income')
        .fold(0.0, (s, t) => s + t.amount);
    final expenses = transactions
        .where((t) => t.type.name == 'expense')
        .fold(0.0, (s, t) => s + t.amount);
    final savings = income - expenses;

    // Group expenses by category
    final byCategory = <String, double>{};
    for (final t in transactions.where((t) => t.type.name == 'expense')) {
      final cat = t.description ?? 'أخرى';
      byCategory[cat] = (byCategory[cat] ?? 0) + t.amount;
    }

    pdf.addPage(
      pw.MultiPage(
        pageFormat: PdfPageFormat.a4,
        textDirection: pw.TextDirection.rtl,
        build: (ctx) => [
          _buildHeader(from, to, profile.fullName ?? ''),
          pw.SizedBox(height: 20),
          _buildSummaryTable(income, expenses, savings),
          pw.SizedBox(height: 20),
          _buildCategoryTable(byCategory),
          pw.SizedBox(height: 20),
          _buildTransactionTable(transactions),
        ],
        footer: (ctx) => pw.Text(
          'تم الإنشاء بواسطة FlowSpend — ${_formatDate(DateTime.now())}',
          style: const pw.TextStyle(fontSize: 8, color: PdfColors.grey),
        ),
      ),
    );

    final dir = await getTemporaryDirectory();
    final fileName = 'flowspend_report_${_isoDate(from)}_${_isoDate(to)}.pdf';
    final file = File('${dir.path}/$fileName');
    await file.writeAsBytes(await pdf.save());
    return file;
  }

  Future<File> exportToCsv({
    required List<TransactionModel> transactions,
    required DateTime from,
    required DateTime to,
  }) async {
    final buffer = StringBuffer();
    buffer.writeln('التاريخ,النوع,الوصف,المبلغ,مشروع,ملاحظة');

    for (final t in transactions) {
      final type = t.type.name == 'income' ? 'دخل' : 'مصروف';
      buffer.writeln([
        _isoDate(t.date),
        type,
        '"${t.description ?? ''}"',
        t.amount.toStringAsFixed(2),
        '"${t.projectTag ?? ''}"',
        '"${t.note ?? ''}"',
      ].join(','),);
    }

    final dir = await getTemporaryDirectory();
    final file = File('${dir.path}/flowspend_${_isoDate(from)}.csv');
    await file.writeAsString(buffer.toString());
    return file;
  }

  Future<void> shareFile(File file) async {
    await SharePlus.instance.share(
      ShareParams(files: [XFile(file.path)]),
    );
  }

  // ─── PDF widget builders ──────────────────────────────────────────────

  pw.Widget _buildHeader(DateTime from, DateTime to, String name) {
    return pw.Column(
      crossAxisAlignment: pw.CrossAxisAlignment.end,
      children: [
        pw.Text(
          'FlowSpend — تقرير مالي',
          style: pw.TextStyle(
            fontSize: 20,
            fontWeight: pw.FontWeight.bold,
            color: PdfColors.teal700,
          ),
        ),
        pw.SizedBox(height: 4),
        pw.Text(
          name,
          style: const pw.TextStyle(fontSize: 14),
        ),
        pw.Text(
          'من ${_formatDate(from)} إلى ${_formatDate(to)}',
          style: const pw.TextStyle(fontSize: 12, color: PdfColors.grey600),
        ),
        pw.Divider(color: PdfColors.teal200),
      ],
    );
  }

  pw.Widget _buildSummaryTable(
    double income,
    double expenses,
    double savings,
  ) {
    return pw.TableHelper.fromTextArray(
      headers: ['البند', 'المبلغ (ج.م)'],
      data: [
        ['إجمالي الدخل', income.toStringAsFixed(2)],
        ['إجمالي المصاريف', expenses.toStringAsFixed(2)],
        ['صافي التوفير', savings.toStringAsFixed(2)],
      ],
      headerStyle:
          pw.TextStyle(fontWeight: pw.FontWeight.bold, color: PdfColors.white),
      headerDecoration: const pw.BoxDecoration(color: PdfColors.teal700),
      border: const pw.TableBorder(
        horizontalInside: pw.BorderSide(color: PdfColors.grey300),
      ),
    );
  }

  pw.Widget _buildCategoryTable(Map<String, double> byCategory) {
    final sorted = byCategory.entries.toList()
      ..sort((a, b) => b.value.compareTo(a.value));

    return pw.Column(
      crossAxisAlignment: pw.CrossAxisAlignment.end,
      children: [
        pw.Text(
          'المصاريف بالتصنيف',
          style: pw.TextStyle(fontWeight: pw.FontWeight.bold, fontSize: 14),
        ),
        pw.SizedBox(height: 8),
        pw.TableHelper.fromTextArray(
          headers: ['التصنيف', 'المبلغ (ج.م)'],
          data: sorted.map((e) => [e.key, e.value.toStringAsFixed(2)]).toList(),
          headerStyle: pw.TextStyle(
            fontWeight: pw.FontWeight.bold,
            color: PdfColors.white,
          ),
          headerDecoration: const pw.BoxDecoration(color: PdfColors.teal700),
        ),
      ],
    );
  }

  pw.Widget _buildTransactionTable(List<TransactionModel> transactions) {
    return pw.Column(
      crossAxisAlignment: pw.CrossAxisAlignment.end,
      children: [
        pw.Text(
          'تفاصيل المعاملات',
          style: pw.TextStyle(fontWeight: pw.FontWeight.bold, fontSize: 14),
        ),
        pw.SizedBox(height: 8),
        pw.TableHelper.fromTextArray(
          headers: ['التاريخ', 'الوصف', 'النوع', 'المبلغ'],
          data: transactions
              .map(
                (t) => [
                  _isoDate(t.date),
                  t.description ?? '',
                  t.type.name == 'income' ? 'دخل' : 'مصروف',
                  t.amount.toStringAsFixed(2),
                ],
              )
              .toList(),
          headerStyle: pw.TextStyle(
            fontWeight: pw.FontWeight.bold,
            color: PdfColors.white,
          ),
          headerDecoration: const pw.BoxDecoration(color: PdfColors.teal700),
          border: const pw.TableBorder(
            horizontalInside: pw.BorderSide(color: PdfColors.grey200),
          ),
        ),
      ],
    );
  }

  String _isoDate(DateTime d) =>
      '${d.year}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}';

  String _formatDate(DateTime d) => '${d.day}/${d.month}/${d.year}';
}

final exportServiceProvider = Provider((_) => ExportService());
