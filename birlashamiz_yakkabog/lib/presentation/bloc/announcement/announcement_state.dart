import 'package:equatable/equatable.dart';
import '../../../core/constants/regions.dart';
import '../../../domain/entities/announcement_entity.dart';

abstract class AnnouncementState extends Equatable {
  final YakkabogRegion selectedRegion;
  const AnnouncementState({this.selectedRegion = YakkabogRegion.barchasi});

  @override
  List<Object?> get props => [selectedRegion];
}

/// Boshlang'ich holat
class AnnouncementInitial extends AnnouncementState {
  const AnnouncementInitial();
}

/// Yuklanmoqda
class AnnouncementLoading extends AnnouncementState {
  const AnnouncementLoading({super.selectedRegion});
}

/// Muvaffaqiyatli yuklandi
class AnnouncementLoaded extends AnnouncementState {
  final List<AnnouncementEntity> announcements;
  final bool hasMore;
  final int currentPage;
  final bool isFromCache;

  const AnnouncementLoaded({
    required this.announcements,
    super.selectedRegion,
    this.hasMore = false,
    this.currentPage = 1,
    this.isFromCache = false,
  });

  @override
  List<Object?> get props => [
    announcements, selectedRegion, hasMore, currentPage, isFromCache,
  ];
}

/// Ko'proq yuklanmoqda (pagination)
class AnnouncementLoadingMore extends AnnouncementLoaded {
  const AnnouncementLoadingMore({
    required super.announcements,
    super.selectedRegion,
    super.hasMore,
    super.currentPage,
  });
}

/// Xato
class AnnouncementError extends AnnouncementState {
  final String message;
  final List<AnnouncementEntity> cachedAnnouncements;

  const AnnouncementError({
    required this.message,
    super.selectedRegion,
    this.cachedAnnouncements = const [],
  });

  @override
  List<Object?> get props => [message, selectedRegion, cachedAnnouncements];
}

/// Yaratish muvaffaqiyatli
class AnnouncementCreated extends AnnouncementState {
  final AnnouncementEntity created;
  const AnnouncementCreated({required this.created, super.selectedRegion});

  @override
  List<Object?> get props => [created, selectedRegion];
}

/// Yaratilmoqda
class AnnouncementCreating extends AnnouncementState {
  const AnnouncementCreating({super.selectedRegion});
}
