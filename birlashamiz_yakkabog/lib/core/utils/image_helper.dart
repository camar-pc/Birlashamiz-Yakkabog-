import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:image_picker/image_picker.dart';
import 'package:flutter_image_compress/flutter_image_compress.dart';
import '../constants/app_constants.dart';

/// Rasm tanlash, siqish va yuklashga tayyorlash
class ImageHelper {
  ImageHelper._();

  static final ImagePicker _picker = ImagePicker();

  /// Galereyadan bir yoki bir nechta rasm tanlash
  static Future<List<File>> pickMultipleFromGallery() async {
    try {
      final images = await _picker.pickMultiImage(
        imageQuality: AppConstants.imageQuality,
        maxWidth: AppConstants.maxImageWidthPx.toDouble(),
        maxHeight: AppConstants.maxImageHeightPx.toDouble(),
      );
      if (images.isEmpty) return [];
      final files = images
          .take(AppConstants.maxImageCount)
          .map((xf) => File(xf.path))
          .toList();
      return await _compressAll(files);
    } catch (e) {
      debugPrint('[ImageHelper] Galereya xato: $e');
      return [];
    }
  }

  /// Kameradan rasm olish
  static Future<File?> pickFromCamera() async {
    try {
      final image = await _picker.pickImage(
        source: ImageSource.camera,
        imageQuality: AppConstants.imageQuality,
        maxWidth: AppConstants.maxImageWidthPx.toDouble(),
        maxHeight: AppConstants.maxImageHeightPx.toDouble(),
      );
      if (image == null) return null;
      return await _compress(File(image.path));
    } catch (e) {
      debugPrint('[ImageHelper] Kamera xato: $e');
      return null;
    }
  }

  /// Rasm siqish
  static Future<File?> _compress(File file) async {
    try {
      final targetPath = file.path.replaceAll(
        RegExp(r'\.(jpg|jpeg|png)$', caseSensitive: false),
        '_compressed.jpg',
      );
      final result = await FlutterImageCompress.compressAndGetFile(
        file.path,
        targetPath,
        quality: AppConstants.imageQuality,
        minWidth: AppConstants.maxImageWidthPx,
        minHeight: AppConstants.maxImageHeightPx,
        format: CompressFormat.jpeg,
      );
      if (result == null) return file;
      return File(result.path);
    } catch (e) {
      debugPrint('[ImageHelper] Siqishda xato: $e');
      return file;
    }
  }

  static Future<List<File>> _compressAll(List<File> files) async {
    final List<File> compressed = [];
    for (final file in files) {
      final c = await _compress(file);
      if (c != null) compressed.add(c);
    }
    return compressed;
  }

  /// Rasm hajmini foizda kamaytirish (MB)
  static String fileSizeMb(File file) {
    final bytes = file.lengthSync();
    return '${(bytes / 1024 / 1024).toStringAsFixed(2)} MB';
  }
}
