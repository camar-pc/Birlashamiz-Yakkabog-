import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/constants/regions.dart';
import '../../../core/di/injection_container.dart';
import '../../../core/router/app_router.dart';
import '../../../core/theme/app_colors.dart';
import '../../bloc/announcement/announcement_bloc.dart';
import '../../bloc/announcement/announcement_event.dart';
import '../../bloc/announcement/announcement_state.dart';
import '../../bloc/promo/promo_cubit.dart';
import '../../bloc/promo/promo_state.dart';
import '../../widgets/atoms/ag_shimmer.dart';
import '../../widgets/molecules/announcement_card.dart';
import '../../widgets/organisms/dashboard_header.dart';
import '../../widgets/organisms/promo_carousel.dart';

/// Bosh sahifa — E'lonlar va Aksiyalar birlashtirilgan dashboard
class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  int _selectedIndex = 0;
  late final AnnouncementBloc _announcementBloc;
  late final PromoCubit _promoCubit;
  YakkabogRegion _selectedRegion = YakkabogRegion.barchasi;

  @override
  void initState() {
    super.initState();
    _announcementBloc = sl<AnnouncementBloc>()
      ..add(const LoadAnnouncementsEvent());
    _promoCubit = sl<PromoCubit>()..loadPromos();
  }

  @override
  void dispose() {
    _announcementBloc.close();
    _promoCubit.close();
    super.dispose();
  }

  void _onRegionChanged(YakkabogRegion region) {
    setState(() => _selectedRegion = region);
    _announcementBloc.add(FilterByRegionEvent(region));
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bg = isDark ? AppColors.darkBackground : AppColors.lightBackground;
    final navBg = isDark ? AppColors.darkSurface : AppColors.lightBackground;
    final primary = isDark ? AppColors.darkPrimary : AppColors.lightPrimary;
    final textColor = isDark ? AppColors.darkText : AppColors.lightText;
    final secondary = isDark ? AppColors.darkTextSecondary : AppColors.lightTextSecondary;
    final border = isDark ? AppColors.darkBorder : AppColors.lightBorder;

    return MultiBlocProvider(
      providers: [
        BlocProvider.value(value: _announcementBloc),
        BlocProvider.value(value: _promoCubit),
      ],
      child: Scaffold(
        backgroundColor: bg,
        body: SafeArea(
          child: RefreshIndicator(
            color: primary,
            onRefresh: () async {
              _announcementBloc.add(
                LoadAnnouncementsEvent(region: _selectedRegion, refresh: true),
              );
              await _promoCubit.refresh();
            },
            child: CustomScrollView(
              physics: const AlwaysScrollableScrollPhysics(),
              slivers: [
                // Dashboard header (sticky)
                SliverToBoxAdapter(
                  child: DashboardHeader(
                    selectedRegion: _selectedRegion,
                    onRegionChanged: _onRegionChanged,
                  ),
                ),

                // Aksiyalar karuseli
                SliverToBoxAdapter(
                  child: BlocBuilder<PromoCubit, PromoState>(
                    builder: (context, state) {
                      if (state.isLoading) {
                        return const Padding(
                          padding: EdgeInsets.all(16),
                          child: AgShimmer(height: 170, borderRadius: 18),
                        );
                      }
                      if (state.activePromos.isEmpty) {
                        return const SizedBox.shrink();
                      }
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 20),
                        child: PromoCarousel(
                          promos: state.activePromos,
                          onPromoTap: (promo) {
                            Navigator.of(context).pushNamed(AppRouter.promos);
                          },
                        ),
                      );
                    },
                  ),
                ),

                // E'lonlar sarlavhasi
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
                    child: Row(
                      children: [
                        Container(
                          width: 4,
                          height: 18,
                          decoration: BoxDecoration(
                            gradient: AppColors.primaryGradient,
                            borderRadius: BorderRadius.circular(2),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Text(
                          AppStrings.mahalliyElonlar,
                          style: TextStyle(
                            fontFamily: 'Outfit',
                            fontSize: 17,
                            fontWeight: FontWeight.w700,
                            color: textColor,
                          ),
                        ),
                        const Spacer(),
                        GestureDetector(
                          onTap: () => Navigator.of(context)
                              .pushNamed(AppRouter.announcements),
                          child: Text(
                            AppStrings.kopraq,
                            style: TextStyle(
                              fontFamily: 'Inter',
                              fontSize: 13,
                              fontWeight: FontWeight.w500,
                              color: primary,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ).animate().fadeIn(duration: 400.ms),
                ),

                // E'lonlar ro'yxati
                BlocBuilder<AnnouncementBloc, AnnouncementState>(
                  builder: (context, state) {
                    if (state is AnnouncementLoading) {
                      return SliverPadding(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        sliver: SliverList(
                          delegate: SliverChildBuilderDelegate(
                            (_, __) => const AnnouncementCardShimmer(),
                            childCount: 4,
                          ),
                        ),
                      );
                    }

                    if (state is AnnouncementError &&
                        state.cachedAnnouncements.isEmpty) {
                      return SliverToBoxAdapter(
                        child: _buildErrorWidget(
                          context,
                          state.message,
                          primary,
                          secondary,
                        ),
                      );
                    }

                    final announcements = state is AnnouncementLoaded
                        ? state.announcements
                        : state is AnnouncementError
                            ? state.cachedAnnouncements
                            : [];

                    if (announcements.isEmpty) {
                      return SliverToBoxAdapter(
                        child: _buildEmptyWidget(secondary),
                      );
                    }

                    return SliverPadding(
                      padding: const EdgeInsets.fromLTRB(16, 0, 16, 100),
                      sliver: SliverList(
                        delegate: SliverChildBuilderDelegate(
                          (context, index) {
                            if (index < announcements.length) {
                              final ann = announcements[index];
                              return AnnouncementCard(
                                announcement: ann,
                                index: index,
                                onTap: () =>
                                    Navigator.of(context).pushNamed(
                                  AppRouter.announcementDetail,
                                  arguments: ann,
                                ),
                              );
                            }
                            // Load more
                            if (state is AnnouncementLoaded && state.hasMore) {
                              return Center(
                                child: Padding(
                                  padding: const EdgeInsets.all(16),
                                  child: CircularProgressIndicator(
                                    color: primary,
                                  ),
                                ),
                              );
                            }
                            return null;
                          },
                          childCount: announcements.length +
                              (state is AnnouncementLoaded && state.hasMore
                                  ? 1
                                  : 0),
                        ),
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        ),

        // Bottom Navigation Bar
        bottomNavigationBar: _buildBottomNav(
          context,
          navBg,
          primary,
          secondary,
          border,
          isDark,
        ),

        // FAB — yangi e'lon
        floatingActionButton: FloatingActionButton.extended(
          onPressed: () =>
              Navigator.of(context).pushNamed(AppRouter.announcements),
          backgroundColor: primary,
          icon: const Icon(Icons.add_rounded, color: Colors.white),
          label: const Text(
            "E'lon",
            style: TextStyle(
              fontFamily: 'Outfit',
              fontWeight: FontWeight.w600,
              color: Colors.white,
            ),
          ),
          elevation: 0,
        ).animate().scale(delay: 800.ms, duration: 400.ms, curve: Curves.elasticOut),
        floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
      ),
    );
  }

  Widget _buildBottomNav(
    BuildContext context,
    Color bg,
    Color primary,
    Color secondary,
    Color border,
    bool isDark,
  ) {
    final items = [
      _NavItem(icon: Icons.home_rounded, label: AppStrings.bosh),
      _NavItem(icon: Icons.campaign_rounded, label: AppStrings.elon),
      _NavItem(icon: Icons.local_shipping_rounded, label: AppStrings.yukTashish),
      _NavItem(icon: Icons.local_offer_rounded, label: AppStrings.arzonBor),
      _NavItem(icon: Icons.person_rounded, label: AppStrings.profil),
    ];

    final routes = [
      null,
      AppRouter.announcements,
      AppRouter.freight,
      AppRouter.promos,
      AppRouter.profile,
    ];

    return Container(
      decoration: BoxDecoration(
        color: bg,
        border: Border(top: BorderSide(color: border, width: 1)),
        boxShadow: [
          BoxShadow(
            color: isDark ? AppColors.darkShadow : AppColors.lightShadow,
            blurRadius: 20,
            offset: const Offset(0, -5),
          ),
        ],
      ),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: List.generate(items.length, (index) {
              final isSelected = _selectedIndex == index;
              return GestureDetector(
                onTap: () {
                  setState(() => _selectedIndex = index);
                  if (routes[index] != null) {
                    Navigator.of(context).pushNamed(routes[index]!);
                  }
                },
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 250),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 8,
                  ),
                  decoration: BoxDecoration(
                    color: isSelected
                        ? primary.withOpacity(0.12)
                        : Colors.transparent,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        items[index].icon,
                        size: 24,
                        color: isSelected ? primary : secondary,
                      ),
                      const SizedBox(height: 2),
                      Text(
                        items[index].label,
                        style: TextStyle(
                          fontFamily: 'Inter',
                          fontSize: 10,
                          fontWeight: isSelected
                              ? FontWeight.w600
                              : FontWeight.w400,
                          color: isSelected ? primary : secondary,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }),
          ),
        ),
      ),
    );
  }

  Widget _buildErrorWidget(
    BuildContext context,
    String message,
    Color primary,
    Color secondary,
  ) {
    return Padding(
      padding: const EdgeInsets.all(32),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.wifi_off_rounded, size: 64, color: secondary),
          const SizedBox(height: 16),
          Text(
            AppStrings.internetYoq,
            style: TextStyle(
              fontFamily: 'Outfit',
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: Theme.of(context).brightness == Brightness.dark
                  ? AppColors.darkText
                  : AppColors.lightText,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            AppStrings.keshDanYuklandi,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontFamily: 'Inter',
              fontSize: 13,
              color: secondary,
            ),
          ),
          const SizedBox(height: 20),
          TextButton.icon(
            onPressed: () {
              _announcementBloc.add(
                LoadAnnouncementsEvent(
                  region: _selectedRegion,
                  refresh: true,
                ),
              );
            },
            icon: Icon(Icons.refresh_rounded, color: primary),
            label: Text(
              AppStrings.qaytaUrinish,
              style: TextStyle(color: primary, fontFamily: 'Inter'),
            ),
          ),
        ],
      ),
    ).animate().fadeIn(duration: 500.ms);
  }

  Widget _buildEmptyWidget(Color secondary) {
    return Padding(
      padding: const EdgeInsets.all(40),
      child: Column(
        children: [
          Icon(Icons.inbox_rounded, size: 64, color: secondary),
          const SizedBox(height: 16),
          Text(
            AppStrings.elonEmpty,
            style: TextStyle(
              fontFamily: 'Inter',
              fontSize: 14,
              color: secondary,
            ),
          ),
        ],
      ),
    ).animate().fadeIn(duration: 500.ms);
  }
}

class _NavItem {
  final IconData icon;
  final String label;
  const _NavItem({required this.icon, required this.label});
}
