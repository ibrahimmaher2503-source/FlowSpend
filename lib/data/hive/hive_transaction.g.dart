// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'hive_transaction.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class HiveTransactionAdapter extends TypeAdapter<HiveTransaction> {
  @override
  final int typeId = 0;

  @override
  HiveTransaction read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return HiveTransaction(
      id: fields[0] as String,
      userId: fields[1] as String,
      walletId: fields[2] as String?,
      categoryId: fields[3] as String?,
      toWalletId: fields[4] as String?,
      amount: fields[5] as double,
      type: fields[6] as String,
      description: fields[7] as String?,
      note: fields[8] as String?,
      date: fields[9] as DateTime,
      projectTag: fields[10] as String?,
      isReimbursable: fields[11] as bool,
      reimbursedAt: fields[12] as DateTime?,
      reimbursedBy: fields[13] as String?,
      subscriptionId: fields[14] as String?,
      installmentId: fields[15] as String?,
      recurringId: fields[16] as String?,
      savingsGoalId: fields[17] as String?,
      receiptUrl: fields[18] as String?,
      locationLat: fields[19] as double?,
      locationLng: fields[20] as double?,
      locationName: fields[21] as String?,
      mood: fields[22] as String?,
      source: fields[23] as String,
      rawSms: fields[24] as String?,
      isDeleted: fields[25] as bool,
      deletedAt: fields[26] as DateTime?,
      createdAt: fields[27] as DateTime?,
      updatedAt: fields[28] as DateTime?,
    );
  }

  @override
  void write(BinaryWriter writer, HiveTransaction obj) {
    writer
      ..writeByte(29)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.userId)
      ..writeByte(2)
      ..write(obj.walletId)
      ..writeByte(3)
      ..write(obj.categoryId)
      ..writeByte(4)
      ..write(obj.toWalletId)
      ..writeByte(5)
      ..write(obj.amount)
      ..writeByte(6)
      ..write(obj.type)
      ..writeByte(7)
      ..write(obj.description)
      ..writeByte(8)
      ..write(obj.note)
      ..writeByte(9)
      ..write(obj.date)
      ..writeByte(10)
      ..write(obj.projectTag)
      ..writeByte(11)
      ..write(obj.isReimbursable)
      ..writeByte(12)
      ..write(obj.reimbursedAt)
      ..writeByte(13)
      ..write(obj.reimbursedBy)
      ..writeByte(14)
      ..write(obj.subscriptionId)
      ..writeByte(15)
      ..write(obj.installmentId)
      ..writeByte(16)
      ..write(obj.recurringId)
      ..writeByte(17)
      ..write(obj.savingsGoalId)
      ..writeByte(18)
      ..write(obj.receiptUrl)
      ..writeByte(19)
      ..write(obj.locationLat)
      ..writeByte(20)
      ..write(obj.locationLng)
      ..writeByte(21)
      ..write(obj.locationName)
      ..writeByte(22)
      ..write(obj.mood)
      ..writeByte(23)
      ..write(obj.source)
      ..writeByte(24)
      ..write(obj.rawSms)
      ..writeByte(25)
      ..write(obj.isDeleted)
      ..writeByte(26)
      ..write(obj.deletedAt)
      ..writeByte(27)
      ..write(obj.createdAt)
      ..writeByte(28)
      ..write(obj.updatedAt);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is HiveTransactionAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
