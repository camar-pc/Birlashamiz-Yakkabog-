import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/utils/date_formatter.dart';
import '../../../core/utils/phone_launcher.dart';
import '../../../domain/entities/freight_entity.dart';
import '../atoms/ag_badge.dart';

/// Yuk tashish e'loni karton widget'i
class FreightCard extends StatelessWidget {
  final FreightEntity freight;
  final VoidCallback? onTap;
  final int index;

  const FreightCard({
    super.key,
    required this.freight,
    this.onTap,
    this.index = 0,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bg = isDark ? AppColors.darkCard : AppColors.lightCard;
    final border = isDark ? AppColors.darkBorder : AppColors.lightBorder;
    final textColor = isDark ? AppColors.darkText : AppColors.lightText;
    final secondary = isDark ? AppColors.darkTextSecondary : AppColors.lightTextSecondary;
    final modeColor = freight.mode == FreightMode.yukBor
        ? AppColors.freight
        : AppColors.lightPrimary;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        decoration: BoxDecoration(
          color: bg,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: border),
          boxShadow: [
            BoxShadow(
              color: isDark ? AppColors.darkShadow : AppColors.lightShadow,
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Mode badge + Mashina turi
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: modeColor.withOpacity(0.12),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      freight.mode == FreightMode.yukBor
                          ? '📦 Yuk bor'
                          : '🚚 Mashina bor',
                      style: TextStyle(
                        fontFamily: 'Inter',
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: modeColor,
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  AgBadge(
                    label: freight.vehicleType.displayName,
                    icon: Icons.local_shipping_outlined,
                  ),
                  const Spacer(),
                  Text(
                    DateFormatter.timeAgo(freight.createdAt),
                    style: TextStyle(
                      fontFamily: 'Inter',
                      fontSize: 11,
                      color: secondary,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),

              // Yo'nalish
              Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _locationRow(
                          Icons.radio_button_checked,
                          AppColors.lightPrimary,
                          freight.fromLocation,
                          textColor,
                          secondary,
                        ),
                        Container(
                          width: 1,
                          height: 16,
                          margin: const EdgeInsets.only(left: 8),
                          color: border,
                        ),
                        _locationRow(
                          Icons.location_on_rounded,
                          AppColors.freight,
                          freight.toLocation,
                          textColor,
                          secondary,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),

              // Tonaj + Narx + Telefon
              Row(
                children: [
                  AgBadge(
                    label: freight.tonnageCategory.displayName,
                    icon: Icons.scale_outlined,
                  ),
                  const SizedBox(width: 8),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: modeColor.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      freight.formattedPrice,
                      style: TextStyle(
                        fontFamily: 'Outfit',
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                        color: modeColor,
                      ),
                    ),
                  ),
                  const Spacer(),
                  // Qo'ng'iroq tugmasi
                  GestureDetector(
                    onTap: () => PhoneLauncher.call(freight.contactPhone),
                    child: Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        gradient: AppColors.primaryGradient,
                        borderRadius: BorderRadius.circular(12),
                        boxShadow: [
                          BoxShadow(
                            color: AppColors.lightPrimary.withOpacity(0.3),
                            blurRadius: 10,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: const Icon(
                        Icons.phone_rounded,
                        color: Colors.white,
                        size: 20,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    )
        .animate(delay: Duration(milliseconds: index * 60))
        .fadeIn(duration: 400.ms)
        .slideY(begin: 0.1, end: 0, duration: 350.ms, curve: Curves.easeOut);
  }

  Widget _locationRow(
    IconData icon,
    Color iconColor,
    String text,
    Color textColor,
    Color secondaryText,
  ) {
    return Row(
      children: [
        Icon(icon, size: 16, color: iconColor),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            text,
            style: TextStyle(
              fontFamily: 'Inter',
              fontSize: 13,
              fontWeight: FontWeight.w500,
              color: textColor,
            ),
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }
}
