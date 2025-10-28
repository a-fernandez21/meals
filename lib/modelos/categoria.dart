import 'package:flutter/animation.dart';

class Categoria {
  const Categoria({
    required this.id,
    required this.titulo,
    this.color = const Color.fromARGB(255, 159, 243, 123),
  });

  final String id;
  final String titulo;
  final Color color;
}
