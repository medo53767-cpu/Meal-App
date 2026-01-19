import 'package:flutter/material.dart';
import 'package:meal_app/models/category_model.dart';
import 'package:meal_app/models/meal.dart';
import 'package:meal_app/screens/meals_screen.dart';

class CategoryGridItems extends StatelessWidget {
  const CategoryGridItems({
    super.key,
    required this.category,

    required this.favoriteMeals,
    required this.availableMeals,
  });

  final Category category;

  final List<Meal> favoriteMeals;
  final List<Meal> availableMeals;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(16),
      onTap: () {
        final filterdMeal = availableMeals
            .where((meal) => meal.categories.contains(category.id))
            .toList();
        Navigator.of(context).push(
          MaterialPageRoute(
            builder: (context) => MealsScreen(
              title: category.title,
              meals: filterdMeal,

              favoriteMeals: favoriteMeals,
            ),
          ),
        );
      },
      child: Container(
        padding: EdgeInsets.all(16),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          gradient: LinearGradient(
            colors: [
              category.color.withValues(alpha: 0.54),
              category.color.withValues(alpha: 0.9),
            ],
          ),
        ),
        child: Text(
          category.title,
          style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}
