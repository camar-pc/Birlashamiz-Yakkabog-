import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/constants/regions.dart';
import '../../../domain/entities/freight_entity.dart';
import '../../../domain/usecases/create_freight_listing_usecase.dart';
import '../../../domain/usecases/get_freight_listings_usecase.dart';
import 'freight_state.dart';

class FreightCubit extends Cubit<FreightState> {
  final GetFreightListingsUseCase getFreightListings;
  final CreateFreightListingUseCase createFreightListing;

  FreightCubit({
    required this.getFreightListings,
    required this.createFreightListing,
  }) : super(const FreightState());

  /// Yuk bor va Mashina bor e'lonlarini birga yuklash
  Future<void> loadAll({
    YakkabogRegion? region,
    VehicleType? vehicleType,
    TonnageCategory? tonnageCategory,
  }) async {
    emit(state.copyWith(
      isLoadingYukBor: true,
      isLoadingMashinaBor: true,
      clearError: true,
    ));

    final yukBorResult = await getFreightListings(
      GetFreightListingsParams(
        mode: FreightMode.yukBor,
        vehicleType: vehicleType,
        tonnageCategory: tonnageCategory,
        region: region,
      ),
    );
    final mashinaBorResult = await getFreightListings(
      GetFreightListingsParams(
        mode: FreightMode.mashinaBor,
        vehicleType: vehicleType,
        region: region,
      ),
    );

    yukBorResult.fold(
      (failure) => emit(
        state.copyWith(
          isLoadingYukBor: false,
          errorMessage: failure.message,
        ),
      ),
      (listings) => emit(
        state.copyWith(
          yukBorListings: listings,
          isLoadingYukBor: false,
        ),
      ),
    );

    mashinaBorResult.fold(
      (failure) => emit(
        state.copyWith(
          isLoadingMashinaBor: false,
          errorMessage: failure.message,
        ),
      ),
      (listings) => emit(
        state.copyWith(
          mashinaBorListings: listings,
          isLoadingMashinaBor: false,
        ),
      ),
    );
  }

  /// Filtrlash
  void applyFilter({
    VehicleType? vehicleType,
    TonnageCategory? tonnageCategory,
  }) {
    emit(state.copyWith(
      selectedVehicleType: vehicleType,
      selectedTonnage: tonnageCategory,
    ));
    loadAll(
      vehicleType: vehicleType ?? state.selectedVehicleType,
      tonnageCategory: tonnageCategory ?? state.selectedTonnage,
    );
  }

  void clearFilters() {
    emit(state.copyWith(
      selectedVehicleType: null,
      selectedTonnage: null,
    ));
    loadAll();
  }

  /// Yangi e'lon yaratish
  Future<void> create(FreightEntity freight) async {
    emit(state.copyWith(isCreating: true, clearError: true));

    final result = await createFreightListing(freight);
    result.fold(
      (failure) => emit(state.copyWith(
        isCreating: false,
        errorMessage: failure.message,
      )),
      (created) {
        final newYukBor = freight.mode == FreightMode.yukBor
            ? [created, ...state.yukBorListings]
            : state.yukBorListings;
        final newMashina = freight.mode == FreightMode.mashinaBor
            ? [created, ...state.mashinaBorListings]
            : state.mashinaBorListings;
        emit(state.copyWith(
          isCreating: false,
          justCreated: created,
          yukBorListings: newYukBor,
          mashinaBorListings: newMashina,
        ));
      },
    );
  }

  void clearJustCreated() => emit(state.copyWith(clearCreated: true));
}
