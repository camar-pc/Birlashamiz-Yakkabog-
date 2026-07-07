import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:get_it/get_it.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../constants/app_constants.dart';
import '../network/dio_client.dart';
import '../network/network_info.dart';

// Data Layer
import '../../data/datasources/local/announcement_local_datasource.dart';
import '../../data/datasources/local/freight_local_datasource.dart';
import '../../data/datasources/local/promo_local_datasource.dart';
import '../../data/datasources/remote/announcement_remote_datasource.dart';
import '../../data/models/announcement_model.dart';
import '../../data/models/freight_model.dart';
import '../../data/models/promo_model.dart';
import '../../data/repositories/announcement_repository_impl.dart';
import '../../data/repositories/freight_repository_impl.dart';
import '../../data/repositories/promo_repository_impl.dart';

// Domain Layer
import '../../domain/repositories/announcement_repository.dart';
import '../../domain/repositories/freight_repository.dart';
import '../../domain/repositories/promo_repository.dart';
import '../../domain/usecases/create_announcement_usecase.dart';
import '../../domain/usecases/create_freight_listing_usecase.dart';
import '../../domain/usecases/get_announcements_usecase.dart';
import '../../domain/usecases/get_freight_listings_usecase.dart';
import '../../domain/usecases/get_promos_usecase.dart';

// Presentation Layer
import '../../presentation/bloc/announcement/announcement_bloc.dart';
import '../../presentation/bloc/freight/freight_cubit.dart';
import '../../presentation/bloc/promo/promo_cubit.dart';
import '../../presentation/bloc/theme/theme_cubit.dart';

/// Global GetIt service locator
final sl = GetIt.instance;

/// Barcha bog'liqliklarni ro'yxatdan o'tkazish
Future<void> initDependencies() async {
  // ── External ─────────────────────────────────────────────────────────────
  final sharedPrefs = await SharedPreferences.getInstance();
  sl.registerSingleton<SharedPreferences>(sharedPrefs);
  sl.registerSingleton<Connectivity>(Connectivity());

  // ── Hive Boxes ────────────────────────────────────────────────────────────
  final announcementBox = await AnnouncementLocalDataSourceImpl.openBox();
  final freightBox = await FreightLocalDataSourceImpl.openBox();
  final promoBox = await PromoLocalDataSourceImpl.openBox();

  // ── Core ──────────────────────────────────────────────────────────────────
  sl.registerSingleton<NetworkInfo>(
    NetworkInfoImpl(connectivity: sl<Connectivity>()),
  );

  sl.registerSingleton<DioClient>(
    DioClient(prefs: sl<SharedPreferences>()),
  );

  // ── Data Sources ──────────────────────────────────────────────────────────
  sl.registerSingleton<AnnouncementLocalDataSource>(
    AnnouncementLocalDataSourceImpl(box: announcementBox),
  );
  sl.registerSingleton<FreightLocalDataSource>(
    FreightLocalDataSourceImpl(box: freightBox),
  );
  sl.registerSingleton<PromoLocalDataSource>(
    PromoLocalDataSourceImpl(box: promoBox),
  );
  sl.registerSingleton<AnnouncementRemoteDataSource>(
    AnnouncementRemoteDataSourceImpl(dioClient: sl<DioClient>()),
  );

  // ── Repositories ──────────────────────────────────────────────────────────
  sl.registerSingleton<AnnouncementRepository>(
    AnnouncementRepositoryImpl(
      remoteDataSource: sl<AnnouncementRemoteDataSource>(),
      localDataSource: sl<AnnouncementLocalDataSource>(),
      networkInfo: sl<NetworkInfo>(),
    ),
  );
  sl.registerSingleton<FreightRepository>(
    FreightRepositoryImpl(
      dioClient: sl<DioClient>(),
      localDataSource: sl<FreightLocalDataSource>(),
      networkInfo: sl<NetworkInfo>(),
    ),
  );
  sl.registerSingleton<PromoRepository>(
    PromoRepositoryImpl(
      dioClient: sl<DioClient>(),
      localDataSource: sl<PromoLocalDataSource>(),
      networkInfo: sl<NetworkInfo>(),
    ),
  );

  // ── Use Cases ─────────────────────────────────────────────────────────────
  sl.registerSingleton<GetAnnouncementsUseCase>(
    GetAnnouncementsUseCase(sl<AnnouncementRepository>()),
  );
  sl.registerSingleton<CreateAnnouncementUseCase>(
    CreateAnnouncementUseCase(sl<AnnouncementRepository>()),
  );
  sl.registerSingleton<GetFreightListingsUseCase>(
    GetFreightListingsUseCase(sl<FreightRepository>()),
  );
  sl.registerSingleton<CreateFreightListingUseCase>(
    CreateFreightListingUseCase(sl<FreightRepository>()),
  );
  sl.registerSingleton<GetPromosUseCase>(
    GetPromosUseCase(sl<PromoRepository>()),
  );

  // ── BLoC / Cubit (factory — har safar yangi instance) ────────────────────
  sl.registerFactory<ThemeCubit>(
    () => ThemeCubit(prefs: sl<SharedPreferences>()),
  );
  sl.registerFactory<AnnouncementBloc>(
    () => AnnouncementBloc(
      getAnnouncements: sl<GetAnnouncementsUseCase>(),
      createAnnouncement: sl<CreateAnnouncementUseCase>(),
    ),
  );
  sl.registerFactory<FreightCubit>(
    () => FreightCubit(
      getFreightListings: sl<GetFreightListingsUseCase>(),
      createFreightListing: sl<CreateFreightListingUseCase>(),
    ),
  );
  sl.registerFactory<PromoCubit>(
    () => PromoCubit(getPromos: sl<GetPromosUseCase>()),
  );
}

/// Hive TypeAdapter'larini ro'yxatdan o'tkazish (main.dart da chaqiriladi)
void registerHiveAdapters() {
  if (!Hive.isAdapterRegistered(AppConstants.announcementTypeId)) {
    Hive.registerAdapter(AnnouncementModelAdapter());
  }
  if (!Hive.isAdapterRegistered(AppConstants.freightTypeId)) {
    Hive.registerAdapter(FreightModelAdapter());
  }
  if (!Hive.isAdapterRegistered(AppConstants.promoTypeId)) {
    Hive.registerAdapter(PromoModelAdapter());
  }
}
