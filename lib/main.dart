import 'package:flutter/material.dart';

import 'package:lista_compras1/widgets/lista_compras.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(useMaterial3: false, brightness: Brightness.light, colorSchemeSeed: Colors.red),
      title: 'Material App',
      home: const ListaCompras(),
    );
  }
}