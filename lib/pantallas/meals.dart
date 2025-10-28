import 'package:flutter/material.dart';
import 'package:meals/modelos/meal.dart';
import 'package:meals/pantallas/meals_detalles.dart';
import 'package:meals/widgets/meal_item.dart';

class MealsScreen extends StatelessWidget {
  const MealsScreen({super.key, this.titulo, required this.meals});

  final String? titulo;
  final List<Meal> meals;

  void selectMeal(BuildContext context, Meal meal) {
    Navigator.of(
      context,
    ).push(MaterialPageRoute(builder: (ctx) => MealsDetalles(meal: meal)));
  }

  @override
  Widget build(BuildContext context) {
    Widget content = ListView.builder(
      itemBuilder: (ctx, index) => Text(meals[index].title),
    );

    if (meals.isEmpty) {
      content = Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text("No hay comidas disponibles"),
            const SizedBox(height: 16),
            Text(
              "Intenta seleccionar otra categoría",
              style: Theme.of(context).textTheme.headlineLarge!.copyWith(
                color: Theme.of(context).colorScheme.onBackground,
              ),
            ),
          ],
        ),
      );
    }

    if (meals.isNotEmpty) {
      content = ListView.builder(
        itemCount: meals.length,
        itemBuilder:
            (ctx, index) => MealItem(
              meal: meals[index],
              onSelectMeal: (context, meal) {
                selectMeal(context, meal);
              },
            ),
      );
    }
    if (titulo == null) {
      return content;
    }

    return Scaffold(
      appBar: AppBar(title: Text(titulo!)),
      // Lista de comidas
      body: content,
    );
  }
}
