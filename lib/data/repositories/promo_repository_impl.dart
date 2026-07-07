import 'package:dartz/dartz.dart';
import '../../../core/error/exceptions.dart';
import '../../../core/error/failures.dart';
import '../../../core/network/dio_client.dart';
import '../../../core/network/network_info.dart';
import '../../../domain/entities/promo_entity.dart';
import '../../../domain/repositories/promo_repository.dart';
import '../../datasources/local/promo_local_datasource.dart';
import '../../models/promo_model.dart';

class PromoRepositoryImpl implements PromoRepository {
  final DioClient dioClient;
  final PromoLocalDataSource localDataSource;
  final NetworkInfo networkInfo;

  const PromoRepositoryImpl({
    required this.dioClient,
    required this.localDataSource,
    required this.networkInfo,
  });

  @override
  Future<Either<Failure, List<PromoEntity>>> getActivePromos({
    String? category,
    int page = 1,
    int pageSize = 20,
  }) async {
    final isConnected = await networkInfo.isConnected;
    if (isConnected) {
      try {
        final queryParams = <String, dynamic>{
          'page': page,
          'page_size': pageSize,
          'active': true,
          if (category != null) 'category': category,
        };
        final response = await dioClient.get(
          '/promos',
          queryParameters: queryParams,
        );
        final data = response.data as Map<String, dynamic>;
        final items = (data['data'] as List<dynamic>?) ?? [];
        final models = items
            .map((item) => PromoModel.fromJson(item as Map<String, dynamic>))
            .toList();
        if (page == 1) {
          await localDataSource.cachePromos(models);
        }
        return Right(models.map((m) => m.toEntity()).toList());
      } on NetworkException catch (e) {
        return Left(NetworkFailure(message: e.message));
      } on ServerException {
        return _loadFromCache(category: category);
      }
    } else {
      return _loadFromCache(category: category);
    }
  }

  Future<Either<Failure, List<PromoEntity>>> _loadFromCache({
    String? category,
  }) async {
    try {
      var cached = await localDataSource.getCachedPromos();
      if (category != null) {
        cached = cached.where((m) => m.category == category).toList();
      }
      return Right(cached.map((m) => m.toEntity()).toList());
    } on CacheException catch (e) {
      return Left(CacheFailure(message: e.message));
    }
  }

  @override
  Future<Either<Failure, PromoEntity>> getPromoById(String id) async {
    try {
      final response = await dioClient.get('/promos/$id');
      final model = PromoModel.fromJson(response.data as Map<String, dynamic>);
      return Right(model.toEntity());
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.message, statusCode: e.statusCode));
    }
  }

  @override
  Future<Either<Failure, List<PromoEntity>>> getMerchantPromos(
    String merchantId,
  ) async {
    try {
      final response = await dioClient.get('/merchants/$merchantId/promos');
      final items = (response.data as List<dynamic>?) ?? [];
      final models = items
          .map((item) => PromoModel.fromJson(item as Map<String, dynamic>))
          .toList();
      return Right(models.map((m) => m.toEntity()).toList());
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.message, statusCode: e.statusCode));
    }
  }
}
