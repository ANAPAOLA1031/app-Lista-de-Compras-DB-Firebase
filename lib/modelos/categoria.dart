import 'package:flutter/material.dart';

enum Categorias  {
vegetales,
frutas,
carnes,
carbohidratos,
dulces,
especias,
higiene,
otros
}

class Categoria {
  final String titulo;
  final Color color;

  Categoria({ required this.titulo, required this.color});
  
}