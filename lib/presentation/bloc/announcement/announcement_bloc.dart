import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/constants/regions.dart';
import '../../../domain/entities/announcement_entity.dart';
import '../../../domain/usecases/create_announcement_usecase.dart';
import '../../../domain/usecases/get_announcements_usecase.dart';
import 'announcement_event.dart';
import 'announcement_state.dart';

class AnnouncementBloc extends Bloc<AnnouncementEvent, AnnouncementState> {
  final GetAnnouncementsUseCase getAnnouncements;
  final CreateAnnouncementUseCase createAnnouncement;

  YakkabogRegion _currentRegion = YakkabogRegion.barchasi;
  String? _currentCategory;
  List<AnnouncementEntity> _currentAnnouncements = [];

  AnnouncementBloc({
    required this.getAnnouncements,
    required this.createAnnouncement,
  }) : super(const AnnouncementInitial()) {
    on<LoadAnnouncementsEvent>(_onLoad);
    on<CreateAnnouncementEvent>(_onCreate);
    on<FilterByRegionEvent>(_onFilterRegion);
    on<DeleteAnnouncementEvent>(_onDelete);
  }

  Future<void> _onLoad(
    LoadAnnouncementsEvent event,
    Emitter<AnnouncementState> emit,
  ) async {
    final isRefresh = event.refresh || event.page == 1;
    _currentRegion = event.region ?? _currentRegion;
    _currentCategory = event.category;

    if (isRefresh) {
      emit(AnnouncementLoading(selectedRegion: _currentRegion));
      _currentAnnouncements = [];
    } else if (state is AnnouncementLoaded) {
      emit(AnnouncementLoadingMore(
        announcements: _currentAnnouncements,
        selectedRegion: _currentRegion,
        hasMore: true,
        currentPage: event.page - 1,
      ));
    }

    final result = await getAnnouncements(
      GetAnnouncementsParams(
        region: _currentRegion,
        category: _currentCategory,
        page: event.page,
      ),
    );

    result.fold(
      (failure) {
        emit(AnnouncementError(
          message: failure.message,
          selectedRegion: _currentRegion,
          cachedAnnouncements: _currentAnnouncements,
        ));
      },
      (announcements) {
        if (isRefresh) {
          _currentAnnouncements = announcements;
        } else {
          _currentAnnouncements = [..._currentAnnouncements, ...announcements];
        }
        emit(AnnouncementLoaded(
          announcements: _currentAnnouncements,
          selectedRegion: _currentRegion,
          hasMore: announcements.length >= 20,
          currentPage: event.page,
          isFromCache: false,
        ));
      },
    );
  }

  Future<void> _onCreate(
    CreateAnnouncementEvent event,
    Emitter<AnnouncementState> emit,
  ) async {
    emit(AnnouncementCreating(selectedRegion: _currentRegion));

    final entity = AnnouncementEntity(
      id: '',
      title: event.title,
      description: event.description,
      contactPhone: event.contactPhone,
      price: event.price,
      isPriceNegotiable: event.isPriceNegotiable,
      region: event.region,
      category: event.category,
      createdAt: DateTime.now(),
    );

    final result = await createAnnouncement(
      CreateAnnouncementParams(
        announcement: entity,
        imagePaths: event.imagePaths,
      ),
    );

    result.fold(
      (failure) => emit(AnnouncementError(
        message: failure.message,
        selectedRegion: _currentRegion,
      )),
      (created) {
        _currentAnnouncements = [created, ..._currentAnnouncements];
        emit(AnnouncementCreated(
          created: created,
          selectedRegion: _currentRegion,
        ));
      },
    );
  }

  Future<void> _onFilterRegion(
    FilterByRegionEvent event,
    Emitter<AnnouncementState> emit,
  ) async {
    _currentRegion = event.region;
    add(LoadAnnouncementsEvent(region: _currentRegion, refresh: true));
  }

  Future<void> _onDelete(
    DeleteAnnouncementEvent event,
    Emitter<AnnouncementState> emit,
  ) async {
    _currentAnnouncements.removeWhere((a) => a.id == event.id);
    if (state is AnnouncementLoaded) {
      emit(AnnouncementLoaded(
        announcements: List.from(_currentAnnouncements),
        selectedRegion: _currentRegion,
      ));
    }
  }
}
