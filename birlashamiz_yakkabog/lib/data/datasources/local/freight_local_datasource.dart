import '../../../core/constants/app_constants.dart';
import '../../../core/error/exceptions.dart';
import 'package:hive/hive.dart';
import '../../models/freight_model.dart';

abstract class FreightLocalDataSource {
  Future<List<FreightModel>> getCachedFreightListings();
  Future<void> cacheFreightListings(List<FreightModel> models);
  Future<void> clearCache();
}

class FreightLocalDataSourceImpl implements FreightLocalDataSource {
  final Box<FreightModel> box;
  const FreightLocalDataSourceImpl({required this.box});

  static Future<Box<FreightModel>> openBox() async {
    return Hive.openBox<FreightModel>(AppConstants.freightBox);
  }

  @override
  Future<List<FreightModel>> getCachedFreightListings() async {
    try {
      final items = box.values.toList();
      items.sort((a, b) => b.createdAt.compareTo(a.createdAt));
      return items;
    } catch (e) {
      throw CacheException(message: 'Yuk keshini o\'qib bo\'lmadi: $e');
    }
  }

  @override
  Future<void> cacheFreightListings(List<FreightModel> models) async {
    try {
      final map = {for (final m in models) m.id: m};
      await box.putAll(map);
    } catch (e) {
      throw CacheException(message: 'Yukni saqlashda xato: $e');
    }
  }

  @override
  Future<void> clearCache() async {
    try {
      await box.clear();
    } catch (e) {
      throw CacheException();
    }
  }
}
