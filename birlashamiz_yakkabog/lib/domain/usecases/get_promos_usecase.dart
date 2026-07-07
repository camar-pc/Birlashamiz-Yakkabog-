import 'package:dartz/dartz.dart';
import '../../core/error/failures.dart';
import '../entities/promo_entity.dart';
import '../repositories/promo_repository.dart';

class GetPromosParams {
  final String? category;
  final int page;
  final int pageSize;
  const GetPromosParams({this.category, this.page = 1, this.pageSize = 20});
}

/// Faol aksiyalar ro'yxatini olish use case
class GetPromosUseCase {
  final PromoRepository repository;
  const GetPromosUseCase(this.repository);

  Future<Either<Failure, List<PromoEntity>>> call(GetPromosParams params) {
    return repository.getActivePromos(
      category: params.category,
      page: params.page,
      pageSize: params.pageSize,
    );
  }
}
