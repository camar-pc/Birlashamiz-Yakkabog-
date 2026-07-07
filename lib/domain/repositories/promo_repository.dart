import 'package:dartz/dartz.dart';
import '../../core/error/failures.dart';
import '../entities/promo_entity.dart';

/// Aksiyalar ombori interfeysi
abstract class PromoRepository {
  Future<Either<Failure, List<PromoEntity>>> getActivePromos({
    String? category,
    int page = 1,
    int pageSize = 20,
  });

  Future<Either<Failure, PromoEntity>> getPromoById(String id);

  Future<Either<Failure, List<PromoEntity>>> getMerchantPromos(
    String merchantId,
  );
}
