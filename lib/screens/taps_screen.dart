import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:meal_app/provider/favorite_provider.dart';
import 'package:meal_app/provider/filter_procvider.dart';
import 'package:meal_app/screens/categories_screen.dart';
import 'package:meal_app/screens/filter_screen.dart';
import 'package:meal_app/screens/meals_screen.dart';
import 'package:meal_app/widgets/main_drawer.dart';
import 'package:meal_app/provider/nav_bar.dart';

class TapsScreen extends ConsumerWidget {
  const TapsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final availableMeals = ref.watch(filteredMealProvider);
    Widget activePage;
    String activeTitle;
    final int selectedPageIndex = ref.watch(navBarProvider);
    if (selectedPageIndex == 0) {
      final favoriteMeals = ref.watch(favoriteMealsProvider);
      activePage = CategoriesScreen(
        favoriteMeals: favoriteMeals,
        availableMeals: availableMeals,
      );
      activeTitle = 'Categories';
    } else {
      final favoriteMeals = ref.watch(favoriteMealsProvider);
      activePage = MealsScreen(
        meals: favoriteMeals,
        favoriteMeals: favoriteMeals,
      );
      activeTitle = 'Favorites';
    }

    return Scaffold(
      appBar: AppBar(title: Text(activeTitle)),
      body: activePage,
      drawer: MainDrawer(
        onSelectedScreen: (String identifire) {
          if (identifire == 'Filters') {
            Navigator.of(context).pop();
            Navigator.of(context).push(
              MaterialPageRoute(builder: (context) => const FilterScreen()),
            );
          } else {
            Navigator.of(context).pop();
          }
        },
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: selectedPageIndex,
        onTap: ref.watch(navBarProvider.notifier).selectPage,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.set_meal),
            label: 'Categories',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.favorite),
            label: 'Favorites',
          ),
        ],
      ),
    );
  }
}
