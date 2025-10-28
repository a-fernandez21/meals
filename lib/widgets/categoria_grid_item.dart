import 'package:flutter/material.dart';
import 'package:meals/main.dart';
import 'package:meals/modelos/categoria.dart';

class CategoriaGridItem extends StatelessWidget {
  const CategoriaGridItem({
    super.key,
    required this.categoria,
    required this.onSeleccionarCategoria,
  });

  final Categoria categoria;

  final void Function() onSeleccionarCategoria;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      // Navegar a la pantalla de recetas al tocar la categoría
      onTap: onSeleccionarCategoria,
      splashColor: Theme.of(context).colorScheme.primary.withOpacity(0.5),
      borderRadius: BorderRadius.circular(16),
      // El contenedor de cada categoria
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          gradient: LinearGradient(
            colors: [
              categoria.color.withOpacity(0.55),
              categoria.color.withOpacity(0.9),
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Text(
          categoria.titulo,
          style: Theme.of(context).textTheme.titleLarge!.copyWith(
            color: Theme.of(context).colorScheme.onBackground,
          ),
        ),
      ),
    );
  }
}
