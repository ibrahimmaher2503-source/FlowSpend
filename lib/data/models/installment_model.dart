import 'package:freezed_annotation/freezed_annotation.dart';
import '../../core/enums/installment_provider.dart';

part 'installment_model.freezed.dart';
part 'installment_model.g.dart';

@freezed
class InstallmentModel with _$InstallmentModel {
  const factory InstallmentModel({
    required String id,
    required String userId,
    required String name,
    required double totalAmount,
    @Default(0) double paidAmount,
    required double monthlyInstallment,
    required int totalInstallments,
    @Default(0) int paidInstallments,
    required DateTime startDate,
    required DateTime endDate,
    @Default(1) int dayOfMonth,
    @Default(InstallmentProvider.other) InstallmentProvider provider,
    String? walletId,
    @Default(3) int reminderDays,
    @Default(false) bool isCompleted,
    String? notes,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) = _InstallmentModel;

  factory InstallmentModel.fromJson(Map<String, dynamic> json) =>
      _$InstallmentModelFromJson(json);

  factory InstallmentModel.fromMap(Map<String, dynamic> map) =>
      InstallmentModel.fromJson(map);
}
