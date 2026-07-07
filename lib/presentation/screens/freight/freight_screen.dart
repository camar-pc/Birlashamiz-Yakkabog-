import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/di/injection_container.dart';
import '../../bloc/freight/freight_cubit.dart';
import '../../bloc/freight/freight_state.dart';
import '../../widgets/molecules/freight_card.dart';
import '../../widgets/atoms/ag_shimmer.dart';
import '../../../core/router/app_router.dart';

class FreightScreen extends StatefulWidget {
  const FreightScreen({super.key});

  @override
  State<FreightScreen> createState() => _FreightScreenState();
}

class _FreightScreenState extends State<FreightScreen> with SingleTickerProviderStateMixin {
  late final FreightCubit _cubit;
  late final TabController _tabController;

  @override
  void initState() {
    super.initState();
    _cubit = sl<FreightCubit>()..loadAll();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _cubit.close();
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: _cubit,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Yuk tashish'),
          bottom: TabBar(
            controller: _tabController,
            tabs: const [
              Tab(text: 'Yuk bor'),
              Tab(text: 'Mashina bor'),
            ],
          ),
        ),
        body: BlocBuilder<FreightCubit, FreightState>(
          builder: (context, state) {
            return TabBarView(
              controller: _tabController,
              children: [
                _buildList(state.yukBorListings, state.isLoadingYukBor),
                _buildList(state.mashinaBorListings, state.isLoadingMashinaBor),
              ],
            );
          },
        ),
        floatingActionButton: FloatingActionButton(
          onPressed: () => Navigator.of(context).pushNamed(AppRouter.freightForm),
          child: const Icon(Icons.add),
        ),
      ),
    );
  }

  Widget _buildList(List listings, bool isLoading) {
    if (isLoading) {
      return ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: 4,
        itemBuilder: (_, __) => const Padding(
          padding: EdgeInsets.only(bottom: 12),
          child: AgShimmer(height: 140, borderRadius: 16),
        ),
      );
    }

    if (listings.isEmpty) {
      return const Center(child: Text('Hozircha e\'lonlar yo\'q'));
    }

    return RefreshIndicator(
      onRefresh: () => _cubit.loadAll(),
      child: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: listings.length,
        itemBuilder: (context, index) => FreightCard(
          freight: listings[index],
          index: index,
        ),
      ),
    );
  }
}
