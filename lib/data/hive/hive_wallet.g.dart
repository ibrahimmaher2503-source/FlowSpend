// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'hive_wallet.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class HiveWalletAdapter extends TypeAdapter<HiveWallet> {
  @override
  final int typeId = 1;

  @override
  HiveWallet read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return HiveWallet(
      id: fields[0] as String,
      userId: fields[1] as String,
      name: fields[2] as String,
      nameAr: fields[3] as String?,
      balance: fields[4] as double,
      type: fields[5] as String,
      icon: fields[6] as String?,
      color: fields[7] as String?,
      isHidden: fields[8] as bool,
      isActive: fields[9] as bool,
      sortOrder: fields[10] as int,
      createdAt: fields[11] as DateTime?,
      updatedAt: fields[12] as DateTime?,
    );
  }

  @override
  void write(BinaryWriter writer, HiveWallet obj) {
    writer
      ..writeByte(13)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.userId)
      ..writeByte(2)
      ..write(obj.name)
      ..writeByte(3)
      ..write(obj.nameAr)
      ..writeByte(4)
      ..write(obj.balance)
      ..writeByte(5)
      ..write(obj.type)
      ..writeByte(6)
      ..write(obj.icon)
      ..writeByte(7)
      ..write(obj.color)
      ..writeByte(8)
      ..write(obj.isHidden)
      ..writeByte(9)
      ..write(obj.isActive)
      ..writeByte(10)
      ..write(obj.sortOrder)
      ..writeByte(11)
      ..write(obj.createdAt)
      ..writeByte(12)
      ..write(obj.updatedAt);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is HiveWalletAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
