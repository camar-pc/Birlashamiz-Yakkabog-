// GENERATED — manually written Hive TypeAdapter for FreightModel
import 'package:hive/hive.dart';
import 'freight_model.dart';

class FreightModelAdapter extends TypeAdapter<FreightModel> {
  @override
  final int typeId = 1;

  @override
  FreightModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return FreightModel(
      id: fields[0] as String,
      modeKey: fields[1] as String,
      title: fields[2] as String,
      description: fields[3] as String,
      fromLocation: fields[4] as String,
      toLocation: fields[5] as String,
      fromRegionKey: fields[6] as String,
      toRegionKey: fields[7] as String,
      vehicleTypeKey: fields[8] as String,
      tonnageCategoryKey: fields[9] as String,
      weightKg: fields[10] as double?,
      distanceKm: fields[11] as double?,
      price: fields[12] as double?,
      isPriceNegotiable: fields[13] as bool,
      contactPhone: fields[14] as String,
      pickupDateTime: fields[15] as DateTime?,
      createdAt: fields[16] as DateTime,
      isActive: fields[17] as bool,
      driverName: fields[18] as String?,
    );
  }

  @override
  void write(BinaryWriter writer, FreightModel obj) {
    writer
      ..writeByte(19)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.modeKey)
      ..writeByte(2)
      ..write(obj.title)
      ..writeByte(3)
      ..write(obj.description)
      ..writeByte(4)
      ..write(obj.fromLocation)
      ..writeByte(5)
      ..write(obj.toLocation)
      ..writeByte(6)
      ..write(obj.fromRegionKey)
      ..writeByte(7)
      ..write(obj.toRegionKey)
      ..writeByte(8)
      ..write(obj.vehicleTypeKey)
      ..writeByte(9)
      ..write(obj.tonnageCategoryKey)
      ..writeByte(10)
      ..write(obj.weightKg)
      ..writeByte(11)
      ..write(obj.distanceKm)
      ..writeByte(12)
      ..write(obj.price)
      ..writeByte(13)
      ..write(obj.isPriceNegotiable)
      ..writeByte(14)
      ..write(obj.contactPhone)
      ..writeByte(15)
      ..write(obj.pickupDateTime)
      ..writeByte(16)
      ..write(obj.createdAt)
      ..writeByte(17)
      ..write(obj.isActive)
      ..writeByte(18)
      ..write(obj.driverName);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is FreightModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
