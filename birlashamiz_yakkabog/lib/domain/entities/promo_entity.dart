import 'package:equatable/equatable.dart';

/// Aksiya/chegirma entiteti — Arzon-Bor moduli uchun
class PromoEntity extends Equatable {
  final String id;
  final String title;
  final String description;
  final String merchantId;
  final String merchantName;
  final String? merchantPhone;
  final String? merchantAddress;
  final String? bannerUrl;
  final double discountPercent;
  final double? originalPrice;
  final double? promoPrice;
  final DateTime startsAt;
  final DateTime expiresAt;
  final bool isActive;
  final String category;
  final List<String> tags;

  const PromoEntity({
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
    this.isActive = true,
    required this.category,
    this.tags = const [],
  });

  bool get isExpired => DateTime.now().isAfter(expiresAt);

  bool get isUpcoming => DateTime.now().isBefore(startsAt);

  Duration get remainingDuration {
    final now = DateTime.now();
    if (now.isAfter(expiresAt)) return Duration.zero;
    return expiresAt.difference(now);
  }

  String get discountLabel => '${discountPercent.toStringAsFixed(0)}% chegirma';

  @override
  List<Object?> get props => [
    id, title, description, merchantId, merchantName,
    merchantPhone, merchantAddress, bannerUrl,
    discountPercent, originalPrice, promoPrice,
    startsAt, expiresAt, isActive, category, tags,
  ];
}
