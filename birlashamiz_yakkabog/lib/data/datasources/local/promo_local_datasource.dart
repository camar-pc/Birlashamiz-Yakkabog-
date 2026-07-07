import '../../../core/constants/app_constants.dart';
import '../../../core/error/exceptions.dart';
import 'package:hive/hive.dart';
import '../../models/promo_model.dart';

abstract class PromoLocalDataSource {
  Future<List<PromoModel>> getCachedPromos();
  Future<void> cachePromos(List<PromoModel> models);
  Future<void> clearCache();
}

class PromoLocalDataSourceImpl implements PromoLocalDataSource {
  final Box<PromoModel> box;
  const PromoLocalDataSourceImpl({required this.box});

  static Future<Box<PromoModel>> openBox() async {
    return Hive.openBox<PromoModel>(AppConstants.promoBox);
  }

  @override
  Future<List<PromoModel>> getCachedPromos() async {
    try {
      final items = box.values.where((p) => !p.isExpired).toList();
      items.sort((a, b) => b.startsAt.compareTo(a.startsAt));
      return items;
    } catch (e) {
      throw CacheException(message: 'Promo keshini o\'qib bo\'lmadi: $e');
    }
  }

  @override
  Future<void> cachePromos(List<PromoModel> models) async {
    try {
      final map = {for (final m in models) m.id: m};
      await box.putAll(map);
    } catch (e) {
      throw CacheException(message: 'Promoni saqlashda xato: $e');
    }
  }

  @override
  Future<void> clearCache() async {
    await box.clear();
  }
}
