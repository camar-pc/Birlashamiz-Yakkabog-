import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/di/injection_container.dart';
import '../../../domain/entities/freight_entity.dart';
import '../../bloc/freight/freight_cubit.dart';
import '../../bloc/freight/freight_state.dart';
import '../../widgets/organisms/freight_form.dart';

class FreightFormScreen extends StatefulWidget {
  const FreightFormScreen({super.key});

  @override
  State<FreightFormScreen> createState() => _FreightFormScreenState();
}

class _FreightFormScreenState extends State<FreightFormScreen> with SingleTickerProviderStateMixin {
  late final TabController _tabController;
  late final FreightCubit _cubit;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
    _cubit = sl<FreightCubit>();
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: _cubit,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('E\'lon berish'),
          bottom: TabBar(
            controller: _tabController,
            tabs: const [
              Tab(text: 'Yuk bor'),
              Tab(text: 'Mashina bor'),
            ],
          ),
        ),
        body: BlocConsumer<FreightCubit, FreightState>(
          listener: (context, state) {
            if (state.errorMessage != null) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text(state.errorMessage!)),
              );
            } else if (state.justCreated != null) {
              _cubit.clearJustCreated();
              Navigator.of(context).pop();
            }
          },
          builder: (context, state) {
            return TabBarView(
              controller: _tabController,
              children: [
                FreightForm(
                  mode: FreightMode.yukBor,
                  isLoading: state.isCreating,
                  onSubmit: (entity, _) => _cubit.create(entity),
                ),
                FreightForm(
                  mode: FreightMode.mashinaBor,
                  isLoading: state.isCreating,
                  onSubmit: (entity, _) => _cubit.create(entity),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
