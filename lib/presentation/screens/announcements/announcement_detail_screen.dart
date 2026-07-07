import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../../../domain/entities/announcement_entity.dart';
import '../../../core/utils/date_formatter.dart';
import '../../../core/utils/phone_launcher.dart';
import '../../../core/theme/app_colors.dart';
import '../../widgets/atoms/ag_button.dart';

class AnnouncementDetailScreen extends StatelessWidget {
  final AnnouncementEntity announcement;

  const AnnouncementDetailScreen({super.key, required this.announcement});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final primary = isDark ? AppColors.darkPrimary : AppColors.lightPrimary;

    return Scaffold(
      appBar: AppBar(
        title: const Text('E\'lon haqida'),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (announcement.imageUrl != null)
              CachedNetworkImage(
                imageUrl: announcement.imageUrl!,
                width: double.infinity,
                height: 250,
                fit: BoxFit.cover,
                placeholder: (_, __) => Container(color: Colors.grey.withOpacity(0.2)),
                errorWidget: (_, __, ___) => Container(
                  height: 250,
                  color: Colors.grey.withOpacity(0.2),
                  child: const Center(child: Icon(Icons.broken_image, size: 50)),
                ),
              ),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        DateFormatter.timeAgo(announcement.createdAt),
                        style: TextStyle(color: isDark ? Colors.white54 : Colors.black54),
                      ),
                      Chip(
                        label: Text(announcement.region.displayName),
                        backgroundColor: primary.withOpacity(0.1),
                        labelStyle: TextStyle(color: primary),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    announcement.title,
                    style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    announcement.formattedPrice,
                    style: TextStyle(fontSize: 20, color: primary, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 24),
                  const Text('Tavsif', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 8),
                  Text(
                    announcement.description,
                    style: const TextStyle(fontSize: 16, height: 1.5),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: AgButton(
            label: 'Qo\'ng\'iroq qilish',
            icon: Icons.phone,
            onPressed: () => PhoneLauncher.call(announcement.contactPhone),
          ),
        ),
      ),
    );
  }
}
