import 'package:dartz/dartz.dart';
import 'package:flutter/foundation.dart';
import '../../../core/constants/regions.dart';
import '../../../core/error/exceptions.dart';
import '../../../core/error/failures.dart';
import '../../../core/network/network_info.dart';
import '../../../domain/entities/announcement_entity.dart';
import '../../../domain/repositories/announcement_repository.dart';
import '../../datasources/local/announcement_local_datasource.dart';
import '../../datasources/remote/announcement_remote_datasource.dart';
import '../../models/announcement_model.dart';

/// E'lonlar ombori implementatsiyasi.
/// Tarmoq mavjud → API dan yuklaydi va keshga saqlaydi.
/// Tarmoq yo'q → Hive keshdan qaytaradi.
class AnnouncementRepositoryImpl implements AnnouncementRepository {
  final AnnouncementRemoteDataSource remoteDataSource;
  final AnnouncementLocalDataSource localDataSource;
  final NetworkInfo networkInfo;

  const AnnouncementRepositoryImpl({
    required this.remoteDataSource,
    required this.localDataSource,
    required this.networkInfo,
  });

  @override
  Future<Either<Failure, List<AnnouncementEntity>>> getAnnouncements({
    YakkabogRegion? region,
    String? category,
    int page = 1,
    int pageSize = 20,
  }) async {
    final isConnected = await networkInfo.isConnected;

    if (isConnected) {
      try {
        final models = await remoteDataSource.getAnnouncements(
          region: region,
          category: category,
          page: page,
          pageSize: pageSize,
        );
        // Keshga saqlash (faqat birinchi sahifa)
        if (page == 1) {
          await localDataSource.cacheAnnouncements(models);
        }
        return Right(models.map((m) => m.toEntity()).toList());
      } on NetworkException catch (e) {
        return Left(NetworkFailure(message: e.message));
      } on ServerException catch (e) {
        // Server xatosi bo'lsa keshdan qaytar
        return _loadFromCache(region: region, category: category);
      } catch (e) {
        debugPrint('[AnnouncementRepo] Kutilmagan xato: $e');
        return Left(UnknownFailure(message: e.toString()));
      }
    } else {
      // Internet yo'q — keshdan yukla
      debugPrint('[AnnouncementRepo] Offline — keshdan yuklanmoqda...');
      return _loadFromCache(region: region, category: category);
    }
  }

  Future<Either<Failure, List<AnnouncementEntity>>> _loadFromCache({
    YakkabogRegion? region,
    String? category,
  }) async {
    try {
      var cached = await localDataSource.getCachedAnnouncements();
      // Lokal filtrlash
      if (region != null && region != YakkabogRegion.barchasi) {
        cached = cached.where((m) => m.regionKey == region.apiKey).toList();
      }
      if (category != null && category.isNotEmpty) {
        cached = cached.where((m) => m.category == category).toList();
      }
      return Right(cached.map((m) => m.toEntity()).toList());
    } on CacheException catch (e) {
      return Left(CacheFailure(message: e.message));
    }
  }

  @override
  Future<Either<Failure, AnnouncementEntity>> getAnnouncementById(
    String id,
  ) async {
    final isConnected = await networkInfo.isConnected;
    if (isConnected) {
      try {
        final model = await remoteDataSource.getAnnouncementById(id);
        await localDataSource.cacheAnnouncement(model);
        return Right(model.toEntity());
      } on ServerException catch (e) {
        return Left(ServerFailure(message: e.message, statusCode: e.statusCode));
      }
    } else {
      try {
        final cached = await localDataSource.getCachedAnnouncementById(id);
        if (cached != null) return Right(cached.toEntity());
        return const Left(NotFoundFailure());
      } on CacheException catch (e) {
        return Left(CacheFailure(message: e.message));
      }
    }
  }

  @override
  Future<Either<Failure, AnnouncementEntity>> createAnnouncement(
    AnnouncementEntity announcement,
    List<String> imagePaths,
  ) async {
    try {
      final model = await remoteDataSource.createAnnouncement(
        AnnouncementModel.fromEntity(announcement).toJson(),
        imagePaths,
      );
      await localDataSource.cacheAnnouncement(model);
      return Right(model.toEntity());
    } on NetworkException catch (e) {
      return Left(NetworkFailure(message: e.message));
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.message, statusCode: e.statusCode));
    } catch (e) {
      return Left(UnknownFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, AnnouncementEntity>> updateAnnouncement(
    AnnouncementEntity announcement,
  ) async {
    try {
      final model = await remoteDataSource.updateAnnouncement(
        announcement.id,
        AnnouncementModel.fromEntity(announcement).toJson(),
      );
      await localDataSource.cacheAnnouncement(model);
      return Right(model.toEntity());
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.message, statusCode: e.statusCode));
    }
  }

  @override
  Future<Either<Failure, bool>> deleteAnnouncement(String id) async {
    try {
      await remoteDataSource.deleteAnnouncement(id);
      await localDataSource.deleteAnnouncementFromCache(id);
      return const Right(true);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.message, statusCode: e.statusCode));
    }
  }

  @override
  Future<Either<Failure, List<AnnouncementEntity>>> getMyAnnouncements() async {
    try {
      final models = await remoteDataSource.getMyAnnouncements();
      return Right(models.map((m) => m.toEntity()).toList());
    } on NetworkException catch (e) {
      return Left(NetworkFailure(message: e.message));
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.message, statusCode: e.statusCode));
    }
  }

  @override
  Future<Either<Failure, bool>> clearCache() async {
    try {
      await localDataSource.clearAnnouncementCache();
      return const Right(true);
    } on CacheException catch (e) {
      return Left(CacheFailure(message: e.message));
    }
  }
}
