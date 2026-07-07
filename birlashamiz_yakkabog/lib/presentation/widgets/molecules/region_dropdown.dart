import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../../core/constants/regions.dart';
import '../../../core/theme/app_colors.dart';

/// Yakkabog' mahallalari uchun dinamik dropdown tanlash
class RegionDropdown extends StatelessWidget {
  final YakkabogRegion selectedRegion;
  final void Function(YakkabogRegion) onChanged;
  final bool showAll;
  final bool isCompact;

  const RegionDropdown({
    super.key,
    required this.selectedRegion,
    required this.onChanged,
    this.showAll = true,
    this.isCompact = false,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final primary = isDark ? AppColors.darkPrimary : AppColors.lightPrimary;
    final bg = isDark ? AppColors.darkSurface : AppColors.lightSurface;
    final border = isDark ? AppColors.darkBorder : AppColors.lightBorder;
    final text = isDark ? AppColors.darkText : AppColors.lightText;

    final regions = showAll
        ? YakkabogRegion.values
        : YakkabogRegionExtension.filterableRegions;

    if (isCompact) {
      return _buildHorizontalChips(context, regions, primary);
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 2),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: border),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<YakkabogRegion>(
          value: selectedRegion,
          isExpanded: true,
          icon: Icon(Icons.keyboard_arrow_down_rounded, color: primary, size: 22),
          dropdownColor: isDark ? AppColors.darkCard : AppColors.lightCard,
          style: TextStyle(
            fontFamily: 'Inter',
            fontSize: 14,
            fontWeight: FontWeight.w500,
            color: text,
          ),
          onChanged: (value) {
            if (value != null) onChanged(value);
          },
          selectedItemBuilder: (context) {
            return regions.map((region) {
              return Row(
                children: [
                  Container(
                    width: 8,
                    height: 8,
                    decoration: BoxDecoration(
                      color: region.color,
                      shape: BoxShape.circle,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    region.displayName,
                    style: TextStyle(
                      color: text,
                      fontFamily: 'Inter',
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              );
            }).toList();
          },
          items: regions.map((region) {
            final isSelected = region == selectedRegion;
            return DropdownMenuItem<YakkabogRegion>(
              value: region,
              child: Row(
                children: [
                  Container(
                    width: 10,
                    height: 10,
                    decoration: BoxDecoration(
                      color: region.color,
                      shape: BoxShape.circle,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      region.displayName,
                      style: TextStyle(
                        color: isSelected ? primary : text,
                        fontFamily: 'Inter',
                        fontSize: 14,
                        fontWeight:
                            isSelected ? FontWeight.w600 : FontWeight.w400,
                      ),
                    ),
                  ),
                  if (isSelected)
                    Icon(Icons.check_rounded, color: primary, size: 18),
                ],
              ),
            );
          }).toList(),
        ),
      ),
    ).animate().fadeIn(duration: 300.ms);
  }

  /// Gorizontal chip tanlash (kompakt rejim)
  Widget _buildHorizontalChips(
    BuildContext context,
    List<YakkabogRegion> regions,
    Color primary,
  ) {
    return SizedBox(
      height: 36,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: regions.length,
        separatorBuilder: (_, __) => const SizedBox(width: 8),
        itemBuilder: (context, index) {
          final region = regions[index];
          final isSelected = region == selectedRegion;
          return GestureDetector(
            onTap: () => onChanged(region),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              curve: Curves.easeInOut,
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
              decoration: BoxDecoration(
                color: isSelected
                    ? primary.withOpacity(0.12)
                    : Colors.transparent,
                borderRadius: BorderRadius.circular(100),
                border: Border.all(
                  color: isSelected ? primary : (
                    Theme.of(context).brightness == Brightness.dark
                        ? AppColors.darkBorder
                        : AppColors.lightBorder
                  ),
                  width: isSelected ? 1.5 : 1,
                ),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (isSelected)
                    Container(
                      width: 6,
                      height: 6,
                      margin: const EdgeInsets.only(right: 6),
                      decoration: BoxDecoration(
                        color: region.color,
                        shape: BoxShape.circle,
                      ),
                    ),
                  Text(
                    region.displayName,
                    style: TextStyle(
                      fontFamily: 'Inter',
                      fontSize: 12,
                      fontWeight:
                          isSelected ? FontWeight.w600 : FontWeight.w400,
                      color: isSelected
                          ? primary
                          : (Theme.of(context).brightness == Brightness.dark
                              ? AppColors.darkTextSecondary
                              : AppColors.lightTextSecondary),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
