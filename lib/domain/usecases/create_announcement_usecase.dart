import 'package:dartz/dartz.dart';
import '../../core/error/failures.dart';
import '../entities/announcement_entity.dart';
import '../repositories/announcement_repository.dart';

class CreateAnnouncementParams {
  final AnnouncementEntity announcement;
  final List<String> imagePaths;
  const CreateAnnouncementParams({
    required this.announcement,
    this.imagePaths = const [],
  });
}

/// Yangi e'lon yaratish use case
class CreateAnnouncementUseCase {
  final AnnouncementRepository repository;
  const CreateAnnouncementUseCase(this.repository);

  Future<Either<Failure, AnnouncementEntity>> call(
    CreateAnnouncementParams params,
  ) {
    return repository.createAnnouncement(
      params.announcement,
      params.imagePaths,
    );
  }
}
