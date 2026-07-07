import 'package:equatable/equatable.dart';
import '../../core/constants/regions.dart';

/// Yuk tashish e'loni entiteti
enum FreightMode { yukBor, mashinaBor }

enum VehicleType { labo, porter, kamaz, yengilMoshina, bortli, boshqa }

enum TonnageCategory { ixcham, ortacha, ogir }

extension VehicleTypeExtension on VehicleType {
  String get displayName {
    switch (this) {
      case VehicleType.labo: return 'Labo';
      case VehicleType.porter: return 'Porter';
      case VehicleType.kamaz: return 'Kamaz';
      case VehicleType.yengilMoshina: return 'Yengil mashina';
      case VehicleType.bortli: return 'Bortli';
      case VehicleType.boshqa: return 'Boshqa';
    }
  }
}

extension TonnageCategoryExtension on TonnageCategory {
  String get displayName {
    switch (this) {
      case TonnageCategory.ixcham: return 'Ixcham (<500 kg)';
      case TonnageCategory.ortacha: return "O'rtacha (500–3000 kg)";
      case TonnageCategory.ogir: return "Og'ir (>3000 kg)";
    }
  }

  String get apiValue {
    switch (this) {
      case TonnageCategory.ixcham: return 'light';
      case TonnageCategory.ortacha: return 'medium';
      case TonnageCategory.ogir: return 'heavy';
    }
  }
}

class FreightEntity extends Equatable {
  final String id;
  final FreightMode mode;
  final String title;
  final String description;
  final String fromLocation;
  final String toLocation;
  final YakkabogRegion fromRegion;
  final YakkabogRegion toRegion;
  final VehicleType vehicleType;
  final TonnageCategory tonnageCategory;
  final double? weightKg;
  final double? distanceKm;
  final double? price;
  final bool isPriceNegotiable;
  final String contactPhone;
  final DateTime? pickupDateTime;
  final DateTime createdAt;
  final bool isActive;
  final String? driverName;

  const FreightEntity({
    required this.id,
    required this.mode,
    required this.title,
    required this.description,
    required this.fromLocation,
    required this.toLocation,
    required this.fromRegion,
    required this.toRegion,
    required this.vehicleType,
    required this.tonnageCategory,
    this.weightKg,
    this.distanceKm,
    this.price,
    this.isPriceNegotiable = true,
    required this.contactPhone,
    this.pickupDateTime,
    required this.createdAt,
    this.isActive = true,
    this.driverName,
  });

  String get formattedPrice =>
      isPriceNegotiable ? 'Kelishiladi' : "${price?.toStringAsFixed(0) ?? '?'} so'm";

  String get routeSummary => '$fromLocation → $toLocation';

  @override
  List<Object?> get props => [
    id, mode, title, description, fromLocation, toLocation,
    fromRegion, toRegion, vehicleType, tonnageCategory,
    weightKg, distanceKm, price, isPriceNegotiable,
    contactPhone, pickupDateTime, createdAt, isActive, driverName,
  ];
}
