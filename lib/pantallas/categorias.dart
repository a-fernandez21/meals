import 'package:flutter/material.dart';
import 'package:meals/data/categoria_ficticia.dart';
import 'package:meals/modelos/categoria.dart';
import 'package:meals/modelos/meal.dart';
import 'package:meals/widgets/categoria_grid_item.dart';
import 'package:meals/pantallas/meals.dart';

class CategoriasScreen extends StatelessWidget {
  const CategoriasScreen({super.key, required this.availableMeals});

  final List<Meal> availableMeals;

  void _seleccionarCategoria(BuildContext context, Categoria categoria) {
    final filtroMeals =
        availableMeals
            .where((meal) => meal.categories.contains(categoria.id))
            .toList();

    Navigator.of(context).push(
      MaterialPageRoute(
        builder:
            (ctx) => MealsScreen(titulo: categoria.titulo, meals: filtroMeals),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return
    // vista de cuadricula
    GridView(
      padding: const EdgeInsets.all(24),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: 3 / 2,
        crossAxisSpacing: 20,
        mainAxisSpacing: 20,
      ),
      children: [
        // Aquí van los elementos de la cuadricula
        for (final categoria in availableCategories)
          CategoriaGridItem(
            categoria: categoria,
            onSeleccionarCategoria: () {
              _seleccionarCategoria(context, categoria);
            },
          ),
      ],
    );
  }
}
