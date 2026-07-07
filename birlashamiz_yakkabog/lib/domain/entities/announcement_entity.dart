import 'package:equatable/equatable.dart';
import '../../core/constants/regions.dart';

/// E'lon domain entiteti — toza biznes ob'ekti
class AnnouncementEntity extends Equatable {
  final String id;
  final String title;
  final String description;
  final String? imageUrl;
  final List<String> imageUrls;
  final String contactPhone;
  final double? price;
  final bool isPriceNegotiable;
  final YakkabogRegion region;
  final String category;
  final DateTime createdAt;
  final DateTime? expiresAt;
  final bool isActive;
  final String? authorId;
  final String? authorName;

  const AnnouncementEntity({
    required this.id,
    required this.title,
    required this.description,
    this.imageUrl,
    this.imageUrls = const [],
    required this.contactPhone,
    this.price,
    this.isPriceNegotiable = false,
    required this.region,
    required this.category,
    required this.createdAt,
    this.expiresAt,
    this.isActive = true,
    this.authorId,
    this.authorName,
  });

  String get formattedPrice {
    if (isPriceNegotiable) return "Kelishiladi";
    if (price == null) return "Narx ko'rsatilmagan";
    return "${price!.toStringAsFixed(0)} so'm";
  }

  bool get isExpired {
    if (expiresAt == null) return false;
    return DateTime.now().isAfter(expiresAt!);
  }

  AnnouncementEntity copyWith({
    String? id,
    String? title,
    String? description,
    String? imageUrl,
    List<String>? imageUrls,
    String? contactPhone,
    double? price,
    bool? isPriceNegotiable,
    YakkabogRegion? region,
    String? category,
    DateTime? createdAt,
    DateTime? expiresAt,
    bool? isActive,
    String? authorId,
    String? authorName,
  }) {
    return AnnouncementEntity(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      imageUrl: imageUrl ?? this.imageUrl,
      imageUrls: imageUrls ?? this.imageUrls,
      contactPhone: contactPhone ?? this.contactPhone,
      price: price ?? this.price,
      isPriceNegotiable: isPriceNegotiable ?? this.isPriceNegotiable,
      region: region ?? this.region,
      category: category ?? this.category,
      createdAt: createdAt ?? this.createdAt,
      expiresAt: expiresAt ?? this.expiresAt,
      isActive: isActive ?? this.isActive,
      authorId: authorId ?? this.authorId,
      authorName: authorName ?? this.authorName,
    );
  }

  @override
  List<Object?> get props => [
    id, title, description, imageUrl, imageUrls,
    contactPhone, price, isPriceNegotiable, region,
    category, createdAt, expiresAt, isActive, authorId, authorName,
  ];
}
