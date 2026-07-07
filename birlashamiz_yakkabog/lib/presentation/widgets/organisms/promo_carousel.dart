import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/theme/app_colors.dart';
import '../../../domain/entities/promo_entity.dart';
import '../molecules/promo_tile.dart';

/// Aksiyalar gorizontal karusel organizm — avtomatik o'tish bilan
class PromoCarousel extends StatefulWidget {
  final List<PromoEntity> promos;
  final void Function(PromoEntity)? onPromoTap;

  const PromoCarousel({
    super.key,
    required this.promos,
    this.onPromoTap,
  });

  @override
  State<PromoCarousel> createState() => _PromoCarouselState();
}

class _PromoCarouselState extends State<PromoCarousel> {
  late final PageController _pageController;
  Timer? _autoplayTimer;
  int _currentPage = 0;

  @override
  void initState() {
    super.initState();
    _pageController = PageController(viewportFraction: 0.85);
    if (widget.promos.length > 1) {
      _startAutoplay();
    }
  }

  void _startAutoplay() {
    _autoplayTimer = Timer.periodic(
      const Duration(milliseconds: 4000),
      (_) {
        if (!mounted || widget.promos.isEmpty) return;
        final next = (_currentPage + 1) % widget.promos.length;
        _pageController.animateToPage(
          next,
          duration: const Duration(milliseconds: 600),
          curve: Curves.easeInOutCubic,
        );
      },
    );
  }

  @override
  void dispose() {
    _autoplayTimer?.cancel();
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final textColor = isDark ? AppColors.darkText : AppColors.lightText;
    final secondary = isDark ? AppColors.darkTextSecondary : AppColors.lightTextSecondary;

    if (widget.promos.isEmpty) {
      return const SizedBox.shrink();
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Sarlavha qator
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
          child: Row(
            children: [
              Container(
                width: 4,
                height: 18,
                decoration: BoxDecoration(
                  gradient: AppColors.promoGradient,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              const SizedBox(width: 10),
              Text(
                AppStrings.aksiyalar,
                style: TextStyle(
                  fontFamily: 'Outfit',
                  fontSize: 17,
                  fontWeight: FontWeight.w700,
                  color: textColor,
                ),
              ),
              const Spacer(),
              Text(
                '${widget.promos.length} ta',
                style: TextStyle(
                  fontFamily: 'Inter',
                  fontSize: 12,
                  color: secondary,
                ),
              ),
            ],
          ),
        ).animate().fadeIn(duration: 400.ms),

        // Gorizontal karusel
        SizedBox(
          height: 170,
          child: PageView.builder(
            controller: _pageController,
            onPageChanged: (index) {
              setState(() => _currentPage = index);
            },
            itemCount: widget.promos.length,
            itemBuilder: (context, index) {
              return Padding(
                padding: EdgeInsets.only(
                  left: index == 0 ? 16 : 6,
                  right: index == widget.promos.length - 1 ? 16 : 6,
                ),
                child: PromoTile(
                  promo: widget.promos[index],
                  onTap: () => widget.onPromoTap?.call(widget.promos[index]),
                  index: index,
                ),
              );
            },
          ),
        ),

        // Sahifa indikatori
        if (widget.promos.length > 1) ...[
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(
              widget.promos.length,
              (index) => AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                margin: const EdgeInsets.symmetric(horizontal: 3),
                width: _currentPage == index ? 20 : 6,
                height: 6,
                decoration: BoxDecoration(
                  color: _currentPage == index
                      ? AppColors.promo
                      : (isDark ? AppColors.darkBorder : AppColors.lightBorder),
                  borderRadius: BorderRadius.circular(3),
                ),
              ),
            ),
          ),
        ],
      ],
    );
  }
}
