

import 'package:lista_compras1/modelos/categoria.dart';

class Items 
{
  final String id;
  final String nombre;
  final int cantidad;
  final Categoria categoria;

  Items({required this.id, required this.nombre, required this.cantidad, required this.categoria});
  
}