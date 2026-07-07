import 'package:hive/hive.dart';
import '../../../core/constants/app_constants.dart';
import '../../../domain/entities/promo_entity.dart';

part 'promo_model.g.dart';

@HiveType(typeId: AppConstants.promoTypeId)
class PromoModel extends HiveObject {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final String title;

  @HiveField(2)
  final String description;

  @HiveField(3)
  final String merchantId;

  @HiveField(4)
  final String merchantName;

  @HiveField(5)
  final String? merchantPhone;

  @HiveField(6)
  final String? merchantAddress;

  @HiveField(7)
  final String? bannerUrl;

  @HiveField(8)
  final double discountPercent;

  @HiveField(9)
  final double? originalPrice;

  @HiveField(10)
  final double? promoPrice;

  @HiveField(11)
  final DateTime startsAt;

  @HiveField(12)
  final DateTime expiresAt;

  @HiveField(13)
  final bool isActive;

  @HiveField(14)
  final String category;

  @HiveField(15)
  final List<String> tags;

  PromoModel({
    required this.id,
    required this.title,
    required this.description,
    required this.merchantId,
    required this.merchantName,
    this.merchantPhone,
    this.merchantAddress,
    this.bannerUrl,
    required this.discountPercent,
    this.originalPrice,
    this.promoPrice,
    required this.startsAt,
    required this.expiresAt,
    required this.isActive,
    required this.category,
    required this.tags,
  });

  factory PromoModel.fromJson(Map<String, dynamic> json) {
    return PromoModel(
      id: json['id']?.toString() ?? '',
      title: json['title']?.toString() ?? '',
      description: json['description']?.toString() ?? '',
      merchantId: json['merchant_id']?.toString() ?? '',
      merchantName: json['merchant_name']?.toString() ?? '',
      merchantPhone: json['merchant_phone']?.toString(),
      merchantAddress: json['merchant_address']?.toString(),
      bannerUrl: json['banner_url']?.toString(),
      discountPercent: (json['discount_percent'] as num?)?.toDouble() ?? 0,
      originalPrice: (json['original_price'] as num?)?.toDouble(),
      promoPrice: (json['promo_price'] as num?)?.toDouble(),
      startsAt: DateTime.tryParse(json['starts_at']?.toString() ?? '') ??
          DateTime.now(),
      expiresAt: DateTime.tryParse(json['expires_at']?.toString() ?? '') ??
          DateTime.now().add(const Duration(days: 7)),
      isActive: json['is_active'] as bool? ?? true,
      category: json['category']?.toString() ?? '',
      tags: (json['tags'] as List<dynamic>?)
              ?.map((e) => e.toString())
              .toList() ??
          [],
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'title': title,
    'description': description,
    'merchant_id': merchantId,
    'merchant_name': merchantName,
    'merchant_phone': merchantPhone,
    'merchant_address': merchantAddress,
    'banner_url': bannerUrl,
    'discount_percent': discountPercent,
    'original_price': originalPrice,
    'promo_price': promoPrice,
    'starts_at': startsAt.toIso8601String(),
    'expires_at': expiresAt.toIso8601String(),
    'is_active': isActive,
    'category': category,
    'tags': tags,
  };

  PromoEntity toEntity() => PromoEntity(
    id: id,
    title: title,
    description: description,
    merchantId: merchantId,
    merchantName: merchantName,
    merchantPhone: merchantPhone,
    merchantAddress: merchantAddress,
    bannerUrl: bannerUrl,
    discountPercent: discountPercent,
    originalPrice: originalPrice,
    promoPrice: promoPrice,
    startsAt: startsAt,
    expiresAt: expiresAt,
    isActive: isActive,
    category: category,
    tags: tags,
  );

  factory PromoModel.fromEntity(PromoEntity entity) => PromoModel(
    id: entity.id,
    title: entity.title,
    description: entity.description,
    merchantId: entity.merchantId,
    merchantName: entity.merchantName,
    merchantPhone: entity.merchantPhone,
    merchantAddress: entity.merchantAddress,
    bannerUrl: entity.bannerUrl,
    discountPercent: entity.discountPercent,
    originalPrice: entity.originalPrice,
    promoPrice: entity.promoPrice,
    startsAt: entity.startsAt,
    expiresAt: entity.expiresAt,
    isActive: entity.isActive,
    category: entity.category,
    tags: entity.tags,
  );
}
