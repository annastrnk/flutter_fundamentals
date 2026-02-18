import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_fundamentals/cubits/filrers_cubit/filters_cubit.dart';
import 'package:flutter_fundamentals/cubits/filrers_cubit/filters_state.dart';
import 'package:flutter_fundamentals/widgets/filter_switch.dart';

class FiltersScreen extends StatefulWidget {
  const FiltersScreen({super.key});

  @override
  State<FiltersScreen> createState() {
    return _FiltersScreenState();
  }
}

class _FiltersScreenState extends State<FiltersScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Your Filters')),
      body: BlocBuilder<FiltersCubit, FiltersState>(
        builder: (context, activeFilters) {
          final currentMap = activeFilters.filters;

          return Column(
            children: [
              FilterSwitch(
                title: 'Gluten-free',
                subtitle: 'Only include gluten-free meals.',
                value: currentMap[Filter.glutenFree]!,
                onChanged: (isChecked) => context
                    .read<FiltersCubit>()
                    .setFilter(Filter.glutenFree, isChecked),
              ),
              FilterSwitch(
                title: 'Lactose-free',
                subtitle: 'Only include lactose-free meals.',
                value: currentMap[Filter.lactoseFree]!,
                onChanged: (isChecked) => context
                    .read<FiltersCubit>()
                    .setFilter(Filter.lactoseFree, isChecked),
              ),
              FilterSwitch(
                title: 'Vegetarian',
                subtitle: 'Only include vegetarian meals',
                value: currentMap[Filter.vegetarian]!,
                onChanged: (isChecked) => context
                    .read<FiltersCubit>()
                    .setFilter(Filter.vegetarian, isChecked),
              ),
              FilterSwitch(
                title: 'Vegan',
                subtitle: 'Only include vegan meals',
                value: currentMap[Filter.vegan]!,
                onChanged: (isChecked) => context
                    .read<FiltersCubit>()
                    .setFilter(Filter.vegan, isChecked),
              ),
            ],
          );
        },
      ),
    );
  }
}
