import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/di/injection_container.dart';
import '../../bloc/promo/promo_cubit.dart';
import '../../bloc/promo/promo_state.dart';
import '../../widgets/molecules/promo_tile.dart';
import '../../widgets/atoms/ag_shimmer.dart';

class PromoScreen extends StatefulWidget {
  const PromoScreen({super.key});

  @override
  State<PromoScreen> createState() => _PromoScreenState();
}

class _PromoScreenState extends State<PromoScreen> {
  late final PromoCubit _cubit;

  @override
  void initState() {
    super.initState();
    _cubit = sl<PromoCubit>()..loadPromos();
  }

  @override
  void dispose() {
    _cubit.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: _cubit,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Aksiyalar va Chegirmalar'),
        ),
        body: BlocBuilder<PromoCubit, PromoState>(
          builder: (context, state) {
            if (state.isLoading) {
              return GridView.builder(
                padding: const EdgeInsets.all(16),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                  childAspectRatio: 0.8,
                ),
                itemCount: 6,
                itemBuilder: (_, __) => const AgShimmer(borderRadius: 18),
              );
            }

            if (state.errorMessage != null && state.promos.isEmpty) {
              return Center(child: Text(state.errorMessage!));
            }

            if (state.promos.isEmpty) {
              return const Center(child: Text('Hozircha aksiyalar yo\'q'));
            }

            return RefreshIndicator(
              onRefresh: () => _cubit.refresh(),
              child: GridView.builder(
                padding: const EdgeInsets.all(16),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                  childAspectRatio: 0.8,
                ),
                itemCount: state.promos.length,
                itemBuilder: (context, index) => PromoTile(
                  promo: state.promos[index],
                  index: index,
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
