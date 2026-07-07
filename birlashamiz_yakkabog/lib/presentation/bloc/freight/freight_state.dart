import 'package:equatable/equatable.dart';
import '../../../domain/entities/freight_entity.dart';

class FreightState extends Equatable {
  final List<FreightEntity> yukBorListings;
  final List<FreightEntity> mashinaBorListings;
  final bool isLoadingYukBor;
  final bool isLoadingMashinaBor;
  final bool isCreating;
  final String? errorMessage;
  final FreightEntity? justCreated;
  final VehicleType? selectedVehicleType;
  final TonnageCategory? selectedTonnage;

  const FreightState({
    this.yukBorListings = const [],
    this.mashinaBorListings = const [],
    this.isLoadingYukBor = false,
    this.isLoadingMashinaBor = false,
    this.isCreating = false,
    this.errorMessage,
    this.justCreated,
    this.selectedVehicleType,
    this.selectedTonnage,
  });

  FreightState copyWith({
    List<FreightEntity>? yukBorListings,
    List<FreightEntity>? mashinaBorListings,
    bool? isLoadingYukBor,
    bool? isLoadingMashinaBor,
    bool? isCreating,
    String? errorMessage,
    FreightEntity? justCreated,
    VehicleType? selectedVehicleType,
    TonnageCategory? selectedTonnage,
    bool clearError = false,
    bool clearCreated = false,
  }) {
    return FreightState(
      yukBorListings: yukBorListings ?? this.yukBorListings,
      mashinaBorListings: mashinaBorListings ?? this.mashinaBorListings,
      isLoadingYukBor: isLoadingYukBor ?? this.isLoadingYukBor,
      isLoadingMashinaBor: isLoadingMashinaBor ?? this.isLoadingMashinaBor,
      isCreating: isCreating ?? this.isCreating,
      errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
      justCreated: clearCreated ? null : (justCreated ?? this.justCreated),
      selectedVehicleType: selectedVehicleType ?? this.selectedVehicleType,
      selectedTonnage: selectedTonnage ?? this.selectedTonnage,
    );
  }

  @override
  List<Object?> get props => [
    yukBorListings, mashinaBorListings, isLoadingYukBor,
    isLoadingMashinaBor, isCreating, errorMessage, justCreated,
    selectedVehicleType, selectedTonnage,
  ];
}
