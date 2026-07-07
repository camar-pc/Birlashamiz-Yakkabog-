import 'package:hive/hive.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/constants/regions.dart';
import '../../../domain/entities/freight_entity.dart';

part 'freight_model.g.dart';

@HiveType(typeId: AppConstants.freightTypeId)
class FreightModel extends HiveObject {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final String modeKey; // 'yukBor' | 'mashinaBor'

  @HiveField(2)
  final String title;

  @HiveField(3)
  final String description;

  @HiveField(4)
  final String fromLocation;

  @HiveField(5)
  final String toLocation;

  @HiveField(6)
  final String fromRegionKey;

  @HiveField(7)
  final String toRegionKey;

  @HiveField(8)
  final String vehicleTypeKey;

  @HiveField(9)
  final String tonnageCategoryKey;

  @HiveField(10)
  final double? weightKg;

  @HiveField(11)
  final double? distanceKm;

  @HiveField(12)
  final double? price;

  @HiveField(13)
  final bool isPriceNegotiable;

  @HiveField(14)
  final String contactPhone;

  @HiveField(15)
  final DateTime? pickupDateTime;

  @HiveField(16)
  final DateTime createdAt;

  @HiveField(17)
  final bool isActive;

  @HiveField(18)
  final String? driverName;

  FreightModel({
    required this.id,
    required this.modeKey,
    required this.title,
    required this.description,
    required this.fromLocation,
    required this.toLocation,
    required this.fromRegionKey,
    required this.toRegionKey,
    required this.vehicleTypeKey,
    required this.tonnageCategoryKey,
    this.weightKg,
    this.distanceKm,
    this.price,
    required this.isPriceNegotiable,
    required this.contactPhone,
    this.pickupDateTime,
    required this.createdAt,
    required this.isActive,
    this.driverName,
  });

  factory FreightModel.fromJson(Map<String, dynamic> json) {
    return FreightModel(
      id: json['id']?.toString() ?? '',
      modeKey: json['mode']?.toString() ?? 'yukBor',
      title: json['title']?.toString() ?? '',
      description: json['description']?.toString() ?? '',
      fromLocation: json['from_location']?.toString() ?? '',
      toLocation: json['to_location']?.toString() ?? '',
      fromRegionKey: json['from_region']?.toString() ?? 'barchasi',
      toRegionKey: json['to_region']?.toString() ?? 'barchasi',
      vehicleTypeKey: json['vehicle_type']?.toString() ?? 'boshqa',
      tonnageCategoryKey: json['tonnage_category']?.toString() ?? 'ixcham',
      weightKg: (json['weight_kg'] as num?)?.toDouble(),
      distanceKm: (json['distance_km'] as num?)?.toDouble(),
      price: (json['price'] as num?)?.toDouble(),
      isPriceNegotiable: json['is_price_negotiable'] as bool? ?? true,
      contactPhone: json['contact_phone']?.toString() ?? '',
      pickupDateTime: json['pickup_datetime'] != null
          ? DateTime.tryParse(json['pickup_datetime'].toString())
          : null,
      createdAt: DateTime.tryParse(json['created_at']?.toString() ?? '') ??
          DateTime.now(),
      isActive: json['is_active'] as bool? ?? true,
      driverName: json['driver_name']?.toString(),
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'mode': modeKey,
    'title': title,
    'description': description,
    'from_location': fromLocation,
    'to_location': toLocation,
    'from_region': fromRegionKey,
    'to_region': toRegionKey,
    'vehicle_type': vehicleTypeKey,
    'tonnage_category': tonnageCategoryKey,
    'weight_kg': weightKg,
    'distance_km': distanceKm,
    'price': price,
    'is_price_negotiable': isPriceNegotiable,
    'contact_phone': contactPhone,
    'pickup_datetime': pickupDateTime?.toIso8601String(),
    'created_at': createdAt.toIso8601String(),
    'is_active': isActive,
    'driver_name': driverName,
  };

  FreightEntity toEntity() {
    return FreightEntity(
      id: id,
      mode: modeKey == 'mashinaBor' ? FreightMode.mashinaBor : FreightMode.yukBor,
      title: title,
      description: description,
      fromLocation: fromLocation,
      toLocation: toLocation,
      fromRegion: YakkabogRegionExtension.fromString(fromRegionKey),
      toRegion: YakkabogRegionExtension.fromString(toRegionKey),
      vehicleType: VehicleType.values.firstWhere(
        (v) => v.name == vehicleTypeKey,
        orElse: () => VehicleType.boshqa,
      ),
      tonnageCategory: TonnageCategory.values.firstWhere(
        (t) => t.name == tonnageCategoryKey,
        orElse: () => TonnageCategory.ixcham,
      ),
      weightKg: weightKg,
      distanceKm: distanceKm,
      price: price,
      isPriceNegotiable: isPriceNegotiable,
      contactPhone: contactPhone,
      pickupDateTime: pickupDateTime,
      createdAt: createdAt,
      isActive: isActive,
      driverName: driverName,
    );
  }

  factory FreightModel.fromEntity(FreightEntity entity) {
    return FreightModel(
      id: entity.id,
      modeKey: entity.mode.name,
      title: entity.title,
      description: entity.description,
      fromLocation: entity.fromLocation,
      toLocation: entity.toLocation,
      fromRegionKey: entity.fromRegion.apiKey,
      toRegionKey: entity.toRegion.apiKey,
      vehicleTypeKey: entity.vehicleType.name,
      tonnageCategoryKey: entity.tonnageCategory.name,
      weightKg: entity.weightKg,
      distanceKm: entity.distanceKm,
      price: entity.price,
      isPriceNegotiable: entity.isPriceNegotiable,
      contactPhone: entity.contactPhone,
      pickupDateTime: entity.pickupDateTime,
      createdAt: entity.createdAt,
      isActive: entity.isActive,
      driverName: entity.driverName,
    );
  }
}
