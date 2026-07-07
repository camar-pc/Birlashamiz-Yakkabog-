import 'package:dartz/dartz.dart';
import '../../core/constants/regions.dart';
import '../../core/error/failures.dart';
import '../entities/announcement_entity.dart';

/// E'lonlar ombori interfeysi — domain qavati
abstract class AnnouncementRepository {
  /// E'lonlar ro'yxatini olish (hudud va kategoriya bo'yicha filtrlash)
  Future<Either<Failure, List<AnnouncementEntity>>> getAnnouncements({
    YakkabogRegion? region,
    String? category,
    int page = 1,
    int pageSize = 20,
  });

  /// Bitta e'lonni ID bo'yicha olish
  Future<Either<Failure, AnnouncementEntity>> getAnnouncementById(String id);

  /// Yangi e'lon yaratish
  Future<Either<Failure, AnnouncementEntity>> createAnnouncement(
    AnnouncementEntity announcement,
    List<String> imagePaths,
  );

  /// E'lonni yangilash
  Future<Either<Failure, AnnouncementEntity>> updateAnnouncement(
    AnnouncementEntity announcement,
  );

  /// E'lonni o'chirish
  Future<Either<Failure, bool>> deleteAnnouncement(String id);

  /// Foydalanuvchi e'lonlari
  Future<Either<Failure, List<AnnouncementEntity>>> getMyAnnouncements();

  /// Keshni tozalash
  Future<Either<Failure, bool>> clearCache();
}
