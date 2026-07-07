// GENERATED CODE — DO NOT MODIFY BY HAND
// TypeAdapter for AnnouncementModel (manually written for portability)
// Run `flutter packages pub run build_runner build` to regenerate if needed.

import 'package:hive/hive.dart';
import 'announcement_model.dart';

class AnnouncementModelAdapter extends TypeAdapter<AnnouncementModel> {
  @override
  final int typeId = 0;

  @override
  AnnouncementModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return AnnouncementModel(
      id: fields[0] as String,
      title: fields[1] as String,
      description: fields[2] as String,
      imageUrl: fields[3] as String?,
      imageUrls: (fields[4] as List).cast<String>(),
      contactPhone: fields[5] as String,
      price: fields[6] as double?,
      isPriceNegotiable: fields[7] as bool,
      regionKey: fields[8] as String,
      category: fields[9] as String,
      createdAt: fields[10] as DateTime,
      expiresAt: fields[11] as DateTime?,
      isActive: fields[12] as bool,
      authorId: fields[13] as String?,
      authorName: fields[14] as String?,
    );
  }

  @override
  void write(BinaryWriter writer, AnnouncementModel obj) {
    writer
      ..writeByte(15)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.title)
      ..writeByte(2)
      ..write(obj.description)
      ..writeByte(3)
      ..write(obj.imageUrl)
      ..writeByte(4)
      ..write(obj.imageUrls)
      ..writeByte(5)
      ..write(obj.contactPhone)
      ..writeByte(6)
      ..write(obj.price)
      ..writeByte(7)
      ..write(obj.isPriceNegotiable)
      ..writeByte(8)
      ..write(obj.regionKey)
      ..writeByte(9)
      ..write(obj.category)
      ..writeByte(10)
      ..write(obj.createdAt)
      ..writeByte(11)
      ..write(obj.expiresAt)
      ..writeByte(12)
      ..write(obj.isActive)
      ..writeByte(13)
      ..write(obj.authorId)
      ..writeByte(14)
      ..write(obj.authorName);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is AnnouncementModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
