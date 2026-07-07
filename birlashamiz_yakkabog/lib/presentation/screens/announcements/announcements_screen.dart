import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/router/app_router.dart';
import '../../../core/theme/app_colors.dart';
import '../../bloc/announcement/announcement_bloc.dart';
import '../../bloc/announcement/announcement_event.dart';
import '../../bloc/announcement/announcement_state.dart';
import '../../widgets/atoms/ag_shimmer.dart';
import '../../widgets/molecules/announcement_card.dart';

class AnnouncementsScreen extends StatefulWidget {
  const AnnouncementsScreen({super.key});

  @override
  State<AnnouncementsScreen> createState() => _AnnouncementsScreenState();
}

class _AnnouncementsScreenState extends State<AnnouncementsScreen> {
  final _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
  }

  void _onScroll() {
    if (_scrollController.position.pixels >=
        _scrollController.position.maxScrollExtent - 200) {
      final state = context.read<AnnouncementBloc>().state;
      if (state is AnnouncementLoaded && state.hasMore) {
        context.read<AnnouncementBloc>().add(
              LoadAnnouncementsEvent(
                page: state.currentPage + 1,
                refresh: false,
              ),
            );
      }
    }
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final primary = isDark ? AppColors.darkPrimary : AppColors.lightPrimary;

    return Scaffold(
      appBar: AppBar(
        title: const Text(AppStrings.barchaElonlar),
        centerTitle: true,
      ),
      body: BlocBuilder<AnnouncementBloc, AnnouncementState>(
        builder: (context, state) {
          if (state is AnnouncementLoading) {
            return ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: 6,
              itemBuilder: (context, index) => const AnnouncementCardShimmer(),
            );
          }
          
          if (state is AnnouncementError && state.cachedAnnouncements.isEmpty) {
            return Center(
              child: Text(state.message),
            );
          }

          final announcements = state is AnnouncementLoaded
              ? state.announcements
              : state is AnnouncementError
                  ? state.cachedAnnouncements
                  : [];

          if (announcements.isEmpty) {
            return const Center(
              child: Text(AppStrings.elonEmpty),
            );
          }

          return RefreshIndicator(
            onRefresh: () async {
              context
                  .read<AnnouncementBloc>()
                  .add(const LoadAnnouncementsEvent(refresh: true));
            },
            child: ListView.builder(
              controller: _scrollController,
              padding: const EdgeInsets.all(16),
              itemCount: announcements.length +
                  (state is AnnouncementLoaded && state.hasMore ? 1 : 0),
              itemBuilder: (context, index) {
                if (index < announcements.length) {
                  final ann = announcements[index];
                  return AnnouncementCard(
                    announcement: ann,
                    index: index,
                    onTap: () => Navigator.of(context).pushNamed(
                      AppRouter.announcementDetail,
                      arguments: ann,
                    ),
                  );
                }
                return Padding(
                  padding: const EdgeInsets.all(16),
                  child: Center(
                    child: CircularProgressIndicator(color: primary),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
