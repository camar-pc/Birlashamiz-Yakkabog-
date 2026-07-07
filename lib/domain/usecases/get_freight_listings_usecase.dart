import 'package:dartz/dartz.dart';
import '../../core/constants/regions.dart';
import '../../core/error/failures.dart';
import '../entities/freight_entity.dart';
import '../repositories/freight_repository.dart';

class GetFreightListingsParams {
  final FreightMode? mode;
  final VehicleType? vehicleType;
  final TonnageCategory? tonnageCategory;
  final YakkabogRegion? region;
  final int page;
  final int pageSize;

  const GetFreightListingsParams({
    this.mode,
    this.vehicleType,
    this.tonnageCategory,
    this.region,
    this.page = 1,
    this.pageSize = 20,
  });
}

/// Yuk tashish e'lonlari ro'yxatini olish use case
class GetFreightListingsUseCase {
  final FreightRepository repository;
  const GetFreightListingsUseCase(this.repository);

  Future<Either<Failure, List<FreightEntity>>> call(
    GetFreightListingsParams params,
  ) {
    return repository.getFreightListings(
      mode: params.mode,
      vehicleType: params.vehicleType,
      tonnageCategory: params.tonnageCategory,
      region: params.region,
      page: params.page,
      pageSize: params.pageSize,
    );
  }
}
