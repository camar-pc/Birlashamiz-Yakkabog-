// GENERATED — manually written Hive TypeAdapter for PromoModel
import 'package:hive/hive.dart';
import 'promo_model.dart';

class PromoModelAdapter extends TypeAdapter<PromoModel> {
  @override
  final int typeId = 2;

  @override
  PromoModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return PromoModel(
      id: fields[0] as String,
      title: fields[1] as String,
      description: fields[2] as String,
      merchantId: fields[3] as String,
      merchantName: fields[4] as String,
      merchantPhone: fields[5] as String?,
      merchantAddress: fields[6] as String?,
      bannerUrl: fields[7] as String?,
      discountPercent: fields[8] as double,
      originalPrice: fields[9] as double?,
      promoPrice: fields[10] as double?,
      startsAt: fields[11] as DateTime,
      expiresAt: fields[12] as DateTime,
      isActive: fields[13] as bool,
      category: fields[14] as String,
      tags: (fields[15] as List).cast<String>(),
    );
  }

  @override
  void write(BinaryWriter writer, PromoModel obj) {
    writer
      ..writeByte(16)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.title)
      ..writeByte(2)
      ..write(obj.description)
      ..writeByte(3)
      ..write(obj.merchantId)
      ..writeByte(4)
      ..write(obj.merchantName)
      ..writeByte(5)
      ..write(obj.merchantPhone)
      ..writeByte(6)
      ..write(obj.merchantAddress)
      ..writeByte(7)
      ..write(obj.bannerUrl)
      ..writeByte(8)
      ..write(obj.discountPercent)
      ..writeByte(9)
      ..write(obj.originalPrice)
      ..writeByte(10)
      ..write(obj.promoPrice)
      ..writeByte(11)
      ..write(obj.startsAt)
      ..writeByte(12)
      ..write(obj.expiresAt)
      ..writeByte(13)
      ..write(obj.isActive)
      ..writeByte(14)
      ..write(obj.category)
      ..writeByte(15)
      ..write(obj.tags);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is PromoModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
