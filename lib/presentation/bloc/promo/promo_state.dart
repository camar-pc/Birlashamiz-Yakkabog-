import 'package:equatable/equatable.dart';
import '../../../domain/entities/promo_entity.dart';

class PromoState extends Equatable {
  final List<PromoEntity> promos;
  final bool isLoading;
  final String? errorMessage;
  final bool isFromCache;

  const PromoState({
    this.promos = const [],
    this.isLoading = false,
    this.errorMessage,
    this.isFromCache = false,
  });

  PromoState copyWith({
    List<PromoEntity>? promos,
    bool? isLoading,
    String? errorMessage,
    bool? isFromCache,
    bool clearError = false,
  }) {
    return PromoState(
      promos: promos ?? this.promos,
      isLoading: isLoading ?? this.isLoading,
      errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
      isFromCache: isFromCache ?? this.isFromCache,
    );
  }

  /// Countdown timer sahifasi uchun aktiv promolar
  List<PromoEntity> get activePromos =>
      promos.where((p) => !p.isExpired && p.isActive).toList();

  @override
  List<Object?> get props => [promos, isLoading, errorMessage, isFromCache];
}
