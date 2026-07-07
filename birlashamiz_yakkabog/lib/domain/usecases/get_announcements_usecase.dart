import 'package:dartz/dartz.dart';
import '../../core/constants/regions.dart';
import '../../core/error/failures.dart';
import '../entities/announcement_entity.dart';
import '../repositories/announcement_repository.dart';

class GetAnnouncementsParams {
  final YakkabogRegion? region;
  final String? category;
  final int page;
  final int pageSize;

  const GetAnnouncementsParams({
    this.region,
    this.category,
    this.page = 1,
    this.pageSize = 20,
  });
}

/// E'lonlar ro'yxatini olish use case
class GetAnnouncementsUseCase {
  final AnnouncementRepository repository;
  const GetAnnouncementsUseCase(this.repository);

  Future<Either<Failure, List<AnnouncementEntity>>> call(
    GetAnnouncementsParams params,
  ) {
    return repository.getAnnouncements(
      region: params.region,
      category: params.category,
      page: params.page,
      pageSize: params.pageSize,
    );
  }
}
