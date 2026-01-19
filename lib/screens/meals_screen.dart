import 'package:flutter/material.dart';
import 'package:meal_app/models/meal.dart';
import 'package:meal_app/screens/meal_details_screen.dart';
import 'package:meal_app/widgets/meal_item.dart';

class MealsScreen extends StatelessWidget {
  const MealsScreen({
    super.key,
    required this.meals,

    required this.favoriteMeals,
    this.title,
  });

  final String? title;
  final List<Meal> meals;
  final List<Meal> favoriteMeals;
 

  @override
  Widget build(BuildContext context) {
    return title == null
        ? content(context)
        : Scaffold(
            appBar: AppBar(title: Text(title!)),
            body: content(context),
          );
  }

  SingleChildScrollView content(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: meals.map((meal) {
          return MealItem(
            meal: meal,
            onSelectedMeal: (_) {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (ctx) => MealDetailsScreen(
                    meal: meal,

        
                  ),
                ),
              );
            },
          );
        }).toList(),
      ),
    );
  }
}
