import 'package:equatable/equatable.dart';
import '../../core/constants/regions.dart';

/// Foydalanuvchi profil entiteti
class ProfileEntity extends Equatable {
  final String id;
  final String fullName;
  final String phoneNumber;
  final String? avatarUrl;
  final YakkabogRegion region;
  final String? address;
  final DateTime? joinedAt;
  final int totalAnnouncements;
  final int totalFreightListings;
  final bool isVerified;
  final bool isActive;

  const ProfileEntity({
    required this.id,
    required this.fullName,
    required this.phoneNumber,
    this.avatarUrl,
    required this.region,
    this.address,
    this.joinedAt,
    this.totalAnnouncements = 0,
    this.totalFreightListings = 0,
    this.isVerified = false,
    this.isActive = true,
  });

  String get initials {
    final parts = fullName.trim().split(' ');
    if (parts.length >= 2) {
      return '${parts[0][0]}${parts[1][0]}'.toUpperCase();
    }
    return fullName.isNotEmpty ? fullName[0].toUpperCase() : '?';
  }

  ProfileEntity copyWith({
    String? id,
    String? fullName,
    String? phoneNumber,
    String? avatarUrl,
    YakkabogRegion? region,
    String? address,
    DateTime? joinedAt,
    int? totalAnnouncements,
    int? totalFreightListings,
    bool? isVerified,
    bool? isActive,
  }) {
    return ProfileEntity(
      id: id ?? this.id,
      fullName: fullName ?? this.fullName,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      avatarUrl: avatarUrl ?? this.avatarUrl,
      region: region ?? this.region,
      address: address ?? this.address,
      joinedAt: joinedAt ?? this.joinedAt,
      totalAnnouncements: totalAnnouncements ?? this.totalAnnouncements,
      totalFreightListings: totalFreightListings ?? this.totalFreightListings,
      isVerified: isVerified ?? this.isVerified,
      isActive: isActive ?? this.isActive,
    );
  }

  @override
  List<Object?> get props => [
    id, fullName, phoneNumber, avatarUrl, region, address,
    joinedAt, totalAnnouncements, totalFreightListings,
    isVerified, isActive,
  ];
}
