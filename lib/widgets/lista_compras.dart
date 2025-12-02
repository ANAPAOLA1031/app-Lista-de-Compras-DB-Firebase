import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:lista_compras1/modelos/items.dart';
import 'package:lista_compras1/widgets/nuevo_items.dart';
import 'package:http/http.dart' as http;

class ListaCompras extends StatefulWidget {
  const ListaCompras({super.key});

  @override
  State<ListaCompras> createState() => _ListaComprasState();
}

class _ListaComprasState extends State<ListaCompras> {
  List<Items> _listaItems=[];
  bool _estaCargandoDatos = true;
  String? _error;
  @override
  void initState() {
    
    super.initState();
    _cargarItems();
  }
  void _cargarItems(dynamic categorias) async {final url = Uri.https('flutter-apps-212ba-default-rtdb.firebaseio.com','lista-compras.json');
  try {  if (respuesta.body =='null'){
      setState(() {
        _estaCargandoDatos=false;
      });
      return;
    }
    final Map<String, dynamic> listaDatos = json.decode(respuesta.body);
    final List<Items> itemsCargados = [];
    for(final miItem in listaDatos.entries){
      final categoria = categorias.entries.firstWhere((catItem)=> catItem .value.titulo == miItem.value['categoria']).value;
      itemsCargados.add(Items(id: miItem.key, nombre: miItem.value['nombre'], cantidad: miItem.value['cantidad'], categoria: categoria));

    }
setState(() {
  _listaItems = itemsCargados;
  _estaCargandoDatos =false;
});
    final respuesta = await http.get(url);
  } catch(error){
    setState(() {
      _error = error.toString();
      
    });
  }
 }
  
  void _agregarItem()async{
    final nuevoItems =  await Navigator.of(context).push<Items>(MaterialPageRoute(builder: (ctx) => const NuevoItems() ));
    
     if (nuevoItems==null){
      return;
    }
    setState(() {
      _listaItems.add(nuevoItems);
    });
  }
  void _borrarItem(Items item)async{
    final index = _listaItems.indexOf(item);
     setState(() {
      _listaItems.remove(item);
    });
     final url = Uri.https('flutter-apps-212ba-default-rtdb.firebaseio.com','lista-compras/${item.id}.json');
     final respuesta = await http.delete(url);
     if (respuesta.statusCode >=400){
      setState(() {
        _listaItems.insert(index, item);
      });
     }
   
  }

  @override
  Widget build(BuildContext context) {
    Widget contenido = const Center(child: Text('Lista vacia, agregar Item'),);
if (_estaCargandoDatos){ contenido =  const Center(child: CircularProgressIndicator(),);}
if (_listaItems.isNotEmpty){
  contenido =ListView.builder(
        itemCount: _listaItems.length,
        itemBuilder: (ctx,index) => 
      Dismissible(
        onDismissed: (direction) {
          _borrarItem(_listaItems[index]);

        },
        key: ValueKey(_listaItems[index]),
        
        child: ListTile(
        
          title: Text(_listaItems[index].nombre),
          trailing: Text(_listaItems[index].cantidad.toString()),
          leading: Container(width: 24,height: 24, color: _listaItems[index].categoria.color,),
        ),
      ));
}




if (_error !=null){
contenido = const Center(child: Text('Error grave!!!, intentelo despues'),);
}
    return Scaffold(
      appBar: AppBar(
        actions: [IconButton(onPressed: _agregarItem, icon: Icon(Icons.add))],
        title: Text('Lista de compras'),
      ),
      body: contenido,
    );
  }
}