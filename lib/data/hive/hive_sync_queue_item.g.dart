// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'hive_sync_queue_item.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class HiveSyncQueueItemAdapter extends TypeAdapter<HiveSyncQueueItem> {
  @override
  final int typeId = 3;

  @override
  HiveSyncQueueItem read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return HiveSyncQueueItem(
      id: fields[0] as String,
      table: fields[1] as String,
      operation: fields[2] as String,
      payload: fields[3] as String,
      createdAt: fields[4] as DateTime,
      retryCount: fields[5] as int,
    );
  }

  @override
  void write(BinaryWriter writer, HiveSyncQueueItem obj) {
    writer
      ..writeByte(6)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.table)
      ..writeByte(2)
      ..write(obj.operation)
      ..writeByte(3)
      ..write(obj.payload)
      ..writeByte(4)
      ..write(obj.createdAt)
      ..writeByte(5)
      ..write(obj.retryCount);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is HiveSyncQueueItemAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
