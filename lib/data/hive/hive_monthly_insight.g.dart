// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'hive_monthly_insight.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class HiveMonthlyInsightAdapter extends TypeAdapter<HiveMonthlyInsight> {
  @override
  final int typeId = 31;

  @override
  HiveMonthlyInsight read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return HiveMonthlyInsight(
      id: fields[0] as String,
      insightType: fields[1] as String,
      title: fields[2] as String,
      description: fields[3] as String,
      calculatedImpact: fields[4] as double,
      icon: fields[5] as String,
      accentColor: fields[6] as String,
      generatedAt: fields[7] as DateTime,
      userId: fields[8] as String,
    );
  }

  @override
  void write(BinaryWriter writer, HiveMonthlyInsight obj) {
    writer
      ..writeByte(9)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.insightType)
      ..writeByte(2)
      ..write(obj.title)
      ..writeByte(3)
      ..write(obj.description)
      ..writeByte(4)
      ..write(obj.calculatedImpact)
      ..writeByte(5)
      ..write(obj.icon)
      ..writeByte(6)
      ..write(obj.accentColor)
      ..writeByte(7)
      ..write(obj.generatedAt)
      ..writeByte(8)
      ..write(obj.userId);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is HiveMonthlyInsightAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
