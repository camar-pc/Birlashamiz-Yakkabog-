import 'package:flutter/material.dart';

/// Yakkabog' tumanining barcha mahallalari va sektorlari
enum YakkabogRegion {
  barchasi,
  markaz,
  kanor,
  chaydari,
  edil,
  xojailgor,
  samarkand,
  qoshtepa,
  uzbekiston,
  korabog,
  qorasuv,
  mingbuloq,
  sangzor,
  chulloq,
  gulbahor,
  yangiobod,
  lola,
  navbahor,
  mustaqillik,
  tinchlik,
}

/// Region metadatasi va helper metodlari
extension YakkabogRegionExtension on YakkabogRegion {
  String get displayName {
    switch (this) {
      case YakkabogRegion.barchasi:
        return "Barchasi";
      case YakkabogRegion.markaz:
        return "Markaz";
      case YakkabogRegion.kanor:
        return "Kanor";
      case YakkabogRegion.chaydari:
        return "Chaydari";
      case YakkabogRegion.edil:
        return "Edil";
      case YakkabogRegion.xojailgor:
        return "Xo'jailg'or";
      case YakkabogRegion.samarkand:
        return "Samarkand ko'chasi";
      case YakkabogRegion.qoshtepa:
        return "Qo'shtepa";
      case YakkabogRegion.uzbekiston:
        return "O'zbekiston ko'chasi";
      case YakkabogRegion.korabog:
        return "Qorabog'";
      case YakkabogRegion.qorasuv:
        return "Qorasuv";
      case YakkabogRegion.mingbuloq:
        return "Mingbuloq";
      case YakkabogRegion.sangzor:
        return "Sangzor";
      case YakkabogRegion.chulloq:
        return "Chulloq";
      case YakkabogRegion.gulbahor:
        return "Gulbahor";
      case YakkabogRegion.yangiobod:
        return "Yangiobod";
      case YakkabogRegion.lola:
        return "Lola";
      case YakkabogRegion.navbahor:
        return "Navbahor";
      case YakkabogRegion.mustaqillik:
        return "Mustaqillik ko'chasi";
      case YakkabogRegion.tinchlik:
        return "Tinchlik ko'chasi";
    }
  }

  String get apiKey {
    return name;
  }

  /// Ikonka rang kodi (har bir mahalla uchun o'ziga xos rang)
  Color get color {
    switch (this) {
      case YakkabogRegion.barchasi:
        return const Color(0xFF10B981);
      case YakkabogRegion.markaz:
        return const Color(0xFF3B82F6);
      case YakkabogRegion.kanor:
        return const Color(0xFFF59E0B);
      case YakkabogRegion.chaydari:
        return const Color(0xFF8B5CF6);
      case YakkabogRegion.edil:
        return const Color(0xFFEC4899);
      case YakkabogRegion.xojailgor:
        return const Color(0xFF14B8A6);
      case YakkabogRegion.samarkand:
        return const Color(0xFFF97316);
      case YakkabogRegion.qoshtepa:
        return const Color(0xFF6366F1);
      case YakkabogRegion.uzbekiston:
        return const Color(0xFF22C55E);
      default:
        return const Color(0xFF10B981);
    }
  }

  /// Koordinatalar (kelajakdagi xarita integratsiyasi uchun)
  Map<String, double> get coordinates {
    switch (this) {
      case YakkabogRegion.markaz:
        return {'lat': 38.9433, 'lng': 66.9817};
      case YakkabogRegion.kanor:
        return {'lat': 38.9501, 'lng': 66.9923};
      case YakkabogRegion.chaydari:
        return {'lat': 38.9367, 'lng': 66.9745};
      case YakkabogRegion.edil:
        return {'lat': 38.9489, 'lng': 66.9689};
      case YakkabogRegion.xojailgor:
        return {'lat': 38.9412, 'lng': 66.9856};
      case YakkabogRegion.samarkand:
        return {'lat': 38.9455, 'lng': 66.9901};
      default:
        return {'lat': 38.9433, 'lng': 66.9817};
    }
  }

  static YakkabogRegion fromString(String value) {
    return YakkabogRegion.values.firstWhere(
      (e) => e.name == value,
      orElse: () => YakkabogRegion.barchasi,
    );
  }

  static List<YakkabogRegion> get all => YakkabogRegion.values;
  static List<YakkabogRegion> get filterableRegions =>
      YakkabogRegion.values.where((r) => r != YakkabogRegion.barchasi).toList();
}
