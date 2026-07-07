import 'package:dartz/dartz.dart';
import '../../../core/constants/regions.dart';
import '../../../core/error/exceptions.dart';
import '../../../core/error/failures.dart';
import '../../../core/network/dio_client.dart';
import '../../../core/network/network_info.dart';
import '../../../domain/entities/freight_entity.dart';
import '../../../domain/repositories/freight_repository.dart';
import '../../datasources/local/freight_local_datasource.dart';
import '../../models/freight_model.dart';

class FreightRepositoryImpl implements FreightRepository {
  final DioClient dioClient;
  final FreightLocalDataSource localDataSource;
  final NetworkInfo networkInfo;

  const FreightRepositoryImpl({
    required this.dioClient,
    required this.localDataSource,
    required this.networkInfo,
  });

  @override
  Future<Either<Failure, List<FreightEntity>>> getFreightListings({
    FreightMode? mode,
    VehicleType? vehicleType,
    TonnageCategory? tonnageCategory,
    YakkabogRegion? region,
    int page = 1,
    int pageSize = 20,
  }) async {
    final isConnected = await networkInfo.isConnected;
    if (isConnected) {
      try {
        final queryParams = <String, dynamic>{
          'page': page,
          'page_size': pageSize,
          if (mode != null) 'mode': mode.name,
          if (vehicleType != null) 'vehicle_type': vehicleType.name,
          if (tonnageCategory != null)
            'tonnage_category': tonnageCategory.apiValue,
          if (region != null && region != YakkabogRegion.barchasi)
            'region': region.apiKey,
        };
        final response = await dioClient.get(
          '/freight',
          queryParameters: queryParams,
        );
        final data = response.data as Map<String, dynamic>;
        final items = (data['data'] as List<dynamic>?) ?? [];
        final models = items
            .map((item) => FreightModel.fromJson(item as Map<String, dynamic>))
            .toList();
        if (page == 1) {
          await localDataSource.cacheFreightListings(models);
        }
        return Right(models.map((m) => m.toEntity()).toList());
      } on NetworkException catch (e) {
        return Left(NetworkFailure(message: e.message));
      } on ServerException catch (e) {
        return _loadFromCache(mode: mode, vehicleType: vehicleType, region: region);
      }
    } else {
      return _loadFromCache(
        mode: mode,
        vehicleType: vehicleType,
        tonnageCategory: tonnageCategory,
        region: region,
      );
    }
  }

  Future<Either<Failure, List<FreightEntity>>> _loadFromCache({
    FreightMode? mode,
    VehicleType? vehicleType,
    TonnageCategory? tonnageCategory,
    YakkabogRegion? region,
  }) async {
    try {
      var cached = await localDataSource.getCachedFreightListings();
      if (mode != null) {
        cached = cached.where((m) => m.modeKey == mode.name).toList();
      }
      if (vehicleType != null) {
        cached = cached
            .where((m) => m.vehicleTypeKey == vehicleType.name)
            .toList();
      }
      if (tonnageCategory != null) {
        cached = cached
            .where((m) => m.tonnageCategoryKey == tonnageCategory.name)
            .toList();
      }
      if (region != null && region != YakkabogRegion.barchasi) {
        cached = cached
            .where((m) =>
                m.fromRegionKey == region.apiKey ||
                m.toRegionKey == region.apiKey)
            .toList();
      }
      return Right(cached.map((m) => m.toEntity()).toList());
    } on CacheException catch (e) {
      return Left(CacheFailure(message: e.message));
    }
  }

  @override
  Future<Either<Failure, FreightEntity>> getFreightById(String id) async {
    try {
      final response = await dioClient.get('/freight/$id');
      final model = FreightModel.fromJson(response.data as Map<String, dynamic>);
      return Right(model.toEntity());
    } on NetworkException catch (e) {
      return Left(NetworkFailure(message: e.message));
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.message, statusCode: e.statusCode));
    }
  }

  @override
  Future<Either<Failure, FreightEntity>> createFreightListing(
    FreightEntity freight,
  ) async {
    try {
      final response = await dioClient.post(
        '/freight',
        data: FreightModel.fromEntity(freight).toJson(),
      );
      final model = FreightModel.fromJson(response.data as Map<String, dynamic>);
      return Right(model.toEntity());
    } on NetworkException catch (e) {
      return Left(NetworkFailure(message: e.message));
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.message, statusCode: e.statusCode));
    }
  }

  @override
  Future<Either<Failure, FreightEntity>> updateFreightListing(
    FreightEntity freight,
  ) async {
    try {
      final response = await dioClient.put(
        '/freight/${freight.id}',
        data: FreightModel.fromEntity(freight).toJson(),
      );
      final model = FreightModel.fromJson(response.data as Map<String, dynamic>);
      return Right(model.toEntity());
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.message, statusCode: e.statusCode));
    }
  }

  @override
  Future<Either<Failure, bool>> deleteFreightListing(String id) async {
    try {
      await dioClient.delete('/freight/$id');
      return const Right(true);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.message, statusCode: e.statusCode));
    }
  }

  @override
  Future<Either<Failure, List<FreightEntity>>> getMyFreightListings() async {
    try {
      final response = await dioClient.get('/freight/my');
      final items = (response.data as List<dynamic>?) ?? [];
      final models = items
          .map((item) => FreightModel.fromJson(item as Map<String, dynamic>))
          .toList();
      return Right(models.map((m) => m.toEntity()).toList());
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.message, statusCode: e.statusCode));
    }
  }
}
