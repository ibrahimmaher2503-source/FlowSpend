// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'hive_financial_health_score.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class HiveFinancialHealthScoreAdapter
    extends TypeAdapter<HiveFinancialHealthScore> {
  @override
  final int typeId = 30;

  @override
  HiveFinancialHealthScore read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return HiveFinancialHealthScore(
      score: fields[0] as int,
      budgetAdherence: fields[1] as double,
      savingsRate: fields[2] as double,
      streakScore: fields[3] as double,
      goalProgress: fields[4] as double,
      ratingLabel: fields[5] as String,
      lastCalculatedAt: fields[6] as DateTime,
      userId: fields[7] as String,
    );
  }

  @override
  void write(BinaryWriter writer, HiveFinancialHealthScore obj) {
    writer
      ..writeByte(8)
      ..writeByte(0)
      ..write(obj.score)
      ..writeByte(1)
      ..write(obj.budgetAdherence)
      ..writeByte(2)
      ..write(obj.savingsRate)
      ..writeByte(3)
      ..write(obj.streakScore)
      ..writeByte(4)
      ..write(obj.goalProgress)
      ..writeByte(5)
      ..write(obj.ratingLabel)
      ..writeByte(6)
      ..write(obj.lastCalculatedAt)
      ..writeByte(7)
      ..write(obj.userId);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is HiveFinancialHealthScoreAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
