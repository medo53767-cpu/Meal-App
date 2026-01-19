import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:meal_app/provider/meal_provider.dart';

enum Filters { glutenFree, vegan, vegetarian, lactose }

class FilterNotifier extends StateNotifier<Map<Filters, bool>> {
  FilterNotifier()
    : super({
        Filters.glutenFree: false,
        Filters.lactose: false,
        Filters.vegan: false,
        Filters.vegetarian: false,
      });

  void setfilters(Map<Filters, bool> chossenFilter) {
    state = chossenFilter;
  }

  void setfilter(Filters filter, bool isActive) {
    state = {...state, filter: isActive};
  }
}

final filterProvider =
    StateNotifierProvider<FilterNotifier, Map<Filters, bool>>(
      (ref) => FilterNotifier(),
    );

final filteredMealProvider = Provider((ref) {
  final meal = ref.watch(mealsProvider);
  final activeFilter = ref.watch(filterProvider);

  return meal.where((meal) {
    if (activeFilter[Filters.glutenFree]! && !meal.isGlutenFree) {
      return false;
    }
    if (activeFilter[Filters.lactose]! && !meal.isLactoseFree) {
      return false;
    }
    if (activeFilter[Filters.vegan]! && !meal.isVegan) {
      return false;
    }
    if (activeFilter[Filters.vegetarian]! && !meal.isVegetarian) {
      return false;
    }
    return true;
  }).toList();
});
