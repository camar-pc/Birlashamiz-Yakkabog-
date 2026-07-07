import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../domain/usecases/get_promos_usecase.dart';
import 'promo_state.dart';

class PromoCubit extends Cubit<PromoState> {
  final GetPromosUseCase getPromos;

  PromoCubit({required this.getPromos}) : super(const PromoState());

  Future<void> loadPromos({String? category}) async {
    emit(state.copyWith(isLoading: true, clearError: true));

    final result = await getPromos(
      GetPromosParams(category: category),
    );

    result.fold(
      (failure) => emit(state.copyWith(
        isLoading: false,
        errorMessage: failure.message,
      )),
      (promos) => emit(state.copyWith(
        isLoading: false,
        promos: promos,
      )),
    );
  }

  Future<void> refresh() => loadPromos();
}
