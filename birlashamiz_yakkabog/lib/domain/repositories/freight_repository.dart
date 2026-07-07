import 'package:dartz/dartz.dart';
import '../../core/constants/regions.dart';
import '../../core/error/failures.dart';
import '../entities/freight_entity.dart';

/// Yuk tashish ombori interfeysi
abstract class FreightRepository {
  Future<Either<Failure, List<FreightEntity>>> getFreightListings({
    FreightMode? mode,
    VehicleType? vehicleType,
    TonnageCategory? tonnageCategory,
    YakkabogRegion? region,
    int page = 1,
    int pageSize = 20,
  });

  Future<Either<Failure, FreightEntity>> getFreightById(String id);

  Future<Either<Failure, FreightEntity>> createFreightListing(
    FreightEntity freight,
  );

  Future<Either<Failure, FreightEntity>> updateFreightListing(
    FreightEntity freight,
  );

  Future<Either<Failure, bool>> deleteFreightListing(String id);

  Future<Either<Failure, List<FreightEntity>>> getMyFreightListings();
}
