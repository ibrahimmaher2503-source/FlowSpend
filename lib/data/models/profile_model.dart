import 'package:freezed_annotation/freezed_annotation.dart';

part 'profile_model.freezed.dart';
part 'profile_model.g.dart';

@freezed
class ProfileModel with _$ProfileModel {
  const factory ProfileModel({
    required String id,
    String? fullName,
    String? avatarUrl,
    @Default(0) double salary,
    @Default(1) int salaryDate,
    @Default(0) double monthlyLimit,
    @Default('EGP') String defaultCurrency,
    @Default(0) int financeScore,
    @Default(0) int streakDays,
    DateTime? lastStreakDate,
    @Default(false) bool includeDepreciation,
    @Default(false) bool privacyMode,
    @Default(false) bool onboardingDone,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) = _ProfileModel;

  factory ProfileModel.fromJson(Map<String, dynamic> json) =>
      _$ProfileModelFromJson(json);

  factory ProfileModel.fromMap(Map<String, dynamic> map) =>
      ProfileModel.fromJson(map);
}
