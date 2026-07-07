import 'package:hive/hive.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/constants/regions.dart';
import '../../../domain/entities/announcement_entity.dart';

part 'announcement_model.g.dart';

@HiveType(typeId: AppConstants.announcementTypeId)
class AnnouncementModel extends HiveObject {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final String title;

  @HiveField(2)
  final String description;

  @HiveField(3)
  final String? imageUrl;

  @HiveField(4)
  final List<String> imageUrls;

  @HiveField(5)
  final String contactPhone;

  @HiveField(6)
  final double? price;

  @HiveField(7)
  final bool isPriceNegotiable;

  @HiveField(8)
  final String regionKey;

  @HiveField(9)
  final String category;

  @HiveField(10)
  final DateTime createdAt;

  @HiveField(11)
  final DateTime? expiresAt;

  @HiveField(12)
  final bool isActive;

  @HiveField(13)
  final String? authorId;

  @HiveField(14)
  final String? authorName;

  AnnouncementModel({
    required this.id,
    required this.title,
    required this.description,
    this.imageUrl,
    required this.imageUrls,
    required this.contactPhone,
    this.price,
    required this.isPriceNegotiable,
    required this.regionKey,
    required this.category,
    required this.createdAt,
    this.expiresAt,
    required this.isActive,
    this.authorId,
    this.authorName,
  });

  /// JSON → Model
  factory AnnouncementModel.fromJson(Map<String, dynamic> json) {
    return AnnouncementModel(
      id: json['id']?.toString() ?? '',
      title: json['title']?.toString() ?? '',
      description: json['description']?.toString() ?? '',
      imageUrl: json['image_url']?.toString(),
      imageUrls: (json['image_urls'] as List<dynamic>?)
              ?.map((e) => e.toString())
              .toList() ??
          [],
      contactPhone: json['contact_phone']?.toString() ?? '',
      price: (json['price'] as num?)?.toDouble(),
      isPriceNegotiable: json['is_price_negotiable'] as bool? ?? false,
      regionKey: json['region']?.toString() ?? 'barchasi',
      category: json['category']?.toString() ?? '',
      createdAt: DateTime.tryParse(json['created_at']?.toString() ?? '') ??
          DateTime.now(),
      expiresAt: json['expires_at'] != null
          ? DateTime.tryParse(json['expires_at'].toString())
          : null,
      isActive: json['is_active'] as bool? ?? true,
      authorId: json['author_id']?.toString(),
      authorName: json['author_name']?.toString(),
    );
  }

  /// Model → JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'image_url': imageUrl,
      'image_urls': imageUrls,
      'contact_phone': contactPhone,
      'price': price,
      'is_price_negotiable': isPriceNegotiable,
      'region': regionKey,
      'category': category,
      'created_at': createdAt.toIso8601String(),
      'expires_at': expiresAt?.toIso8601String(),
      'is_active': isActive,
      'author_id': authorId,
      'author_name': authorName,
    };
  }

  /// Model → Domain Entity
  AnnouncementEntity toEntity() {
    return AnnouncementEntity(
      id: id,
      title: title,
      description: description,
      imageUrl: imageUrl,
      imageUrls: imageUrls,
      contactPhone: contactPhone,
      price: price,
      isPriceNegotiable: isPriceNegotiable,
      region: YakkabogRegionExtension.fromString(regionKey),
      category: category,
      createdAt: createdAt,
      expiresAt: expiresAt,
      isActive: isActive,
      authorId: authorId,
      authorName: authorName,
    );
  }

  /// Domain Entity → Model
  factory AnnouncementModel.fromEntity(AnnouncementEntity entity) {
    return AnnouncementModel(
      id: entity.id,
      title: entity.title,
      description: entity.description,
      imageUrl: entity.imageUrl,
      imageUrls: entity.imageUrls,
      contactPhone: entity.contactPhone,
      price: entity.price,
      isPriceNegotiable: entity.isPriceNegotiable,
      regionKey: entity.region.apiKey,
      category: entity.category,
      createdAt: entity.createdAt,
      expiresAt: entity.expiresAt,
      isActive: entity.isActive,
      authorId: entity.authorId,
      authorName: entity.authorName,
    );
  }
}
