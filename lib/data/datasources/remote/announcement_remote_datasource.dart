import '../../../core/constants/regions.dart';
import '../../../core/error/exceptions.dart';
import '../../../core/network/dio_client.dart';
import '../../models/announcement_model.dart';

abstract class AnnouncementRemoteDataSource {
  Future<List<AnnouncementModel>> getAnnouncements({
    YakkabogRegion? region,
    String? category,
    int page = 1,
    int pageSize = 20,
  });

  Future<AnnouncementModel> getAnnouncementById(String id);

  Future<AnnouncementModel> createAnnouncement(
    Map<String, dynamic> data,
    List<String> imagePaths,
  );

  Future<AnnouncementModel> updateAnnouncement(
    String id,
    Map<String, dynamic> data,
  );

  Future<bool> deleteAnnouncement(String id);

  Future<List<AnnouncementModel>> getMyAnnouncements();
}

class AnnouncementRemoteDataSourceImpl implements AnnouncementRemoteDataSource {
  final DioClient dioClient;

  const AnnouncementRemoteDataSourceImpl({required this.dioClient});

  @override
  Future<List<AnnouncementModel>> getAnnouncements({
    YakkabogRegion? region,
    String? category,
    int page = 1,
    int pageSize = 20,
  }) async {
    try {
      final queryParams = <String, dynamic>{
        'page': page,
        'page_size': pageSize,
        if (region != null && region != YakkabogRegion.barchasi)
          'region': region.apiKey,
        if (category != null && category.isNotEmpty) 'category': category,
      };
      final response = await dioClient.get(
        '/announcements',
        queryParameters: queryParams,
      );
      final data = response.data as Map<String, dynamic>;
      final items = (data['data'] as List<dynamic>?) ?? [];
      return items
          .map((item) => AnnouncementModel.fromJson(item as Map<String, dynamic>))
          .toList();
    } on NetworkException {
      rethrow;
    } catch (e) {
      throw ServerException(message: e.toString());
    }
  }

  @override
  Future<AnnouncementModel> getAnnouncementById(String id) async {
    try {
      final response = await dioClient.get('/announcements/$id');
      return AnnouncementModel.fromJson(
        response.data as Map<String, dynamic>,
      );
    } on NetworkException {
      rethrow;
    } catch (e) {
      throw ServerException(message: e.toString());
    }
  }

  @override
  Future<AnnouncementModel> createAnnouncement(
    Map<String, dynamic> data,
    List<String> imagePaths,
  ) async {
    try {
      // Avval ma'lumotlar yuborilib, keyin rasmlar yuklansa ham bo'ladi
      final response = await dioClient.post('/announcements', data: data);
      return AnnouncementModel.fromJson(response.data as Map<String, dynamic>);
    } on NetworkException {
      rethrow;
    } catch (e) {
      throw ServerException(message: e.toString());
    }
  }

  @override
  Future<AnnouncementModel> updateAnnouncement(
    String id,
    Map<String, dynamic> data,
  ) async {
    try {
      final response = await dioClient.put('/announcements/$id', data: data);
      return AnnouncementModel.fromJson(response.data as Map<String, dynamic>);
    } catch (e) {
      throw ServerException(message: e.toString());
    }
  }

  @override
  Future<bool> deleteAnnouncement(String id) async {
    try {
      await dioClient.delete('/announcements/$id');
      return true;
    } catch (e) {
      throw ServerException(message: e.toString());
    }
  }

  @override
  Future<List<AnnouncementModel>> getMyAnnouncements() async {
    try {
      final response = await dioClient.get('/announcements/my');
      final items = (response.data as List<dynamic>?) ?? [];
      return items
          .map((item) => AnnouncementModel.fromJson(item as Map<String, dynamic>))
          .toList();
    } catch (e) {
      throw ServerException(message: e.toString());
    }
  }
}
