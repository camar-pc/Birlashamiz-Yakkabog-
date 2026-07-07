import 'package:equatable/equatable.dart';
import '../../../core/constants/regions.dart';

abstract class AnnouncementEvent extends Equatable {
  const AnnouncementEvent();

  @override
  List<Object?> get props => [];
}

/// E'lonlar ro'yxatini yuklash
class LoadAnnouncementsEvent extends AnnouncementEvent {
  final YakkabogRegion? region;
  final String? category;
  final int page;
  final bool refresh;

  const LoadAnnouncementsEvent({
    this.region,
    this.category,
    this.page = 1,
    this.refresh = false,
  });

  @override
  List<Object?> get props => [region, category, page, refresh];
}

/// Yangi e'lon yaratish
class CreateAnnouncementEvent extends AnnouncementEvent {
  final String title;
  final String description;
  final String contactPhone;
  final double? price;
  final bool isPriceNegotiable;
  final YakkabogRegion region;
  final String category;
  final List<String> imagePaths;

  const CreateAnnouncementEvent({
    required this.title,
    required this.description,
    required this.contactPhone,
    this.price,
    this.isPriceNegotiable = false,
    required this.region,
    required this.category,
    this.imagePaths = const [],
  });

  @override
  List<Object?> get props => [
    title, description, contactPhone, price,
    isPriceNegotiable, region, category, imagePaths,
  ];
}

/// Hudud filtri o'zgartirish
class FilterByRegionEvent extends AnnouncementEvent {
  final YakkabogRegion region;
  const FilterByRegionEvent(this.region);

  @override
  List<Object?> get props => [region];
}

/// E'lonni o'chirish
class DeleteAnnouncementEvent extends AnnouncementEvent {
  final String id;
  const DeleteAnnouncementEvent(this.id);

  @override
  List<Object?> get props => [id];
}
