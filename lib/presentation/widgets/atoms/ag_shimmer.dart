import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';
import '../../../core/theme/app_colors.dart';

/// Yuklanayotganda ko'rsatiladigan skeleton animatsiyasi
class AgShimmer extends StatelessWidget {
  final double width;
  final double height;
  final double borderRadius;

  const AgShimmer({
    super.key,
    this.width = double.infinity,
    this.height = 20,
    this.borderRadius = 8,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Shimmer.fromColors(
      baseColor: isDark
          ? AppColors.darkShimmerBase
          : AppColors.lightShimmerBase,
      highlightColor: isDark
          ? AppColors.darkShimmerHighlight
          : AppColors.lightShimmerHighlight,
      child: Container(
        width: width,
        height: height,
        decoration: BoxDecoration(
          color: isDark ? AppColors.darkShimmerBase : AppColors.lightShimmerBase,
          borderRadius: BorderRadius.circular(borderRadius),
        ),
      ),
    );
  }
}

/// E'lon karton shimmer'i
class AnnouncementCardShimmer extends StatelessWidget {
  const AnnouncementCardShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: Theme.of(context).brightness == Brightness.dark
              ? AppColors.darkBorder
              : AppColors.lightBorder,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const AgShimmer(width: 48, height: 48, borderRadius: 12),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const AgShimmer(height: 16),
                    const SizedBox(height: 6),
                    const AgShimmer(width: 120, height: 12),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          const AgShimmer(height: 12),
          const SizedBox(height: 6),
          const AgShimmer(height: 12, width: double.infinity),
          const SizedBox(height: 6),
          const AgShimmer(height: 12, width: 200),
        ],
      ),
    );
  }
}
