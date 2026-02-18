enum Filter { glutenFree, lactoseFree, vegetarian, vegan }

class FiltersState {
  final Map<Filter, bool> filters;

  FiltersState({required this.filters});

  FiltersState copyWith({Map<Filter, bool>? filters}) {
    return FiltersState(
      filters: filters ?? this.filters,
    );
  }
}