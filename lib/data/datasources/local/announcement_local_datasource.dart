import '../../../core/constants/app_constants.dart';
import '../../../core/error/exceptions.dart';
import 'package:hive/hive.dart';
import '../../models/announcement_model.dart';

abstract class AnnouncementLocalDataSource {
  Future<List<AnnouncementModel>> getCachedAnnouncements();
  Future<void> cacheAnnouncements(List<AnnouncementModel> models);
  Future<AnnouncementModel?> getCachedAnnouncementById(String id);
  Future<void> cacheAnnouncement(AnnouncementModel model);
  Future<void> deleteAnnouncementFromCache(String id);
  Future<void> clearAnnouncementCache();
}

class AnnouncementLocalDataSourceImpl implements AnnouncementLocalDataSource {
  final Box<AnnouncementModel> box;

  const AnnouncementLocalDataSourceImpl({required this.box});

  static Future<Box<AnnouncementModel>> openBox() async {
    return Hive.openBox<AnnouncementModel>(AppConstants.announcementBox);
  }

  @override
  Future<List<AnnouncementModel>> getCachedAnnouncements() async {
    try {
      final items = box.values.toList();
      // Yangilar birinchi
      items.sort((a, b) => b.createdAt.compareTo(a.createdAt));
      return items;
    } catch (e) {
      throw CacheException(message: 'E\'lon keshini o\'qib bo\'lmadi: $e');
    }
  }

  @override
  Future<void> cacheAnnouncements(List<AnnouncementModel> models) async {
    try {
      final map = {for (final m in models) m.id: m};
      await box.putAll(map);
    } catch (e) {
      throw CacheException(message: 'E\'lonlarni saqlashda xato: $e');
    }
  }

  @override
  Future<AnnouncementModel?> getCachedAnnouncementById(String id) async {
    try {
      return box.get(id);
    } catch (e) {
      throw CacheException(message: 'E\'lonni o\'qib bo\'lmadi: $e');
    }
  }

  @override
  Future<void> cacheAnnouncement(AnnouncementModel model) async {
    try {
      await box.put(model.id, model);
    } catch (e) {
      throw CacheException(message: 'E\'lonni saqlashda xato: $e');
    }
  }

  @override
  Future<void> deleteAnnouncementFromCache(String id) async {
    try {
      await box.delete(id);
    } catch (e) {
      throw CacheException(message: 'E\'lonni o\'chirishda xato: $e');
    }
  }

  @override
  Future<void> clearAnnouncementCache() async {
    try {
      await box.clear();
    } catch (e) {
      throw CacheException(message: 'Keshni tozalashda xato: $e');
    }
  }
}
