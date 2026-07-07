import 'package:dartz/dartz.dart';
import '../../core/error/failures.dart';
import '../entities/freight_entity.dart';
import '../repositories/freight_repository.dart';

/// Yuk tashish e'loni yaratish use case
class CreateFreightListingUseCase {
  final FreightRepository repository;
  const CreateFreightListingUseCase(this.repository);

  Future<Either<Failure, FreightEntity>> call(FreightEntity freight) {
    return repository.createFreightListing(freight);
  }
}
