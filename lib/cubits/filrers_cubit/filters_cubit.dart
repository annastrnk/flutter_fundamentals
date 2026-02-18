import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_fundamentals/cubits/filrers_cubit/filters_state.dart';

class FiltersCubit extends Cubit<FiltersState> {
  FiltersCubit()
    : super(
        FiltersState(
          filters: {
            Filter.glutenFree: false,
            Filter.lactoseFree: false,
            Filter.vegetarian: false,
            Filter.vegan: false,
          },
        ),
      );
  void setFilter(Filter filter, bool isActive) {
    final updatedFilters = Map<Filter, bool>.from(state.filters);
    updatedFilters[filter] = isActive;

    emit(state.copyWith(filters: updatedFilters));
  }

  void setFilters(Map<Filter, bool> chosenFilters) {
    emit(FiltersState(filters: chosenFilters));
  }
}
