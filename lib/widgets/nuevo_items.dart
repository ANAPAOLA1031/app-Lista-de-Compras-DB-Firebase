import 'package:flutter/material.dart';
import 'package:lista_compras1/modelos/categoria.dart';
import 'package:lista_compras1/modelos/items.dart';

class NuevoItems extends StatefulWidget {
  const NuevoItems({super.key});

  @override
  State<NuevoItems> createState() => _NuevoItemsState();
}

class _NuevoItemsState extends State<NuevoItems> {
  final _formKey = GlobalKey<FormState>();
  String _nombreCapturado = '';
  int _cantidadCapturada = 1;
  var _categoriasSeleccionada = categorias[Categorias.vegetales];
  bool _seEstaEnviando = false;

  void _guardarItem () async{
    if (_formKey.currentState!.validate()) {
      _formKey.currentState!.save();
      setState(() {
        _seEstaEnviando=true;
      });
final url = Uri.https('flutter-apps-212ba-default-rtdb.firebaseio.com','lista-compras.json');
final respuesta = await http.post( Url,headers: {

  'Content-Type':'appication/json'
},
      
        body: json.encode({
          
          'nombre': _nombreCapturado,
          'cantidad': _cantidadCapturada,
          'categoria': _categoriasSeleccionada!.titulo
          }
        )
        
      );
    }
    final Map<String,dynamic> = resData = json.decode(respuesta.body);
    if (!context.mounted){return;}
    Navigator.of(context).pop(Items(id: resData['name'], nombre: _nombreCapturado, cantidad: _cantidadCapturada, categoria: _categoriasSeleccionada!));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Agregar nuevo item'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                maxLength: 50,
                decoration: const InputDecoration(label: Text('Nombre')),
                validator: (valor) {
                  if (valor == null ||
                      valor.isEmpty ||
                      valor.trim().length <= 2 ||
                      valor.trim().length >= 50) {
                    return 'Debe contener más de 2 caracteres y menor 50';
                  }
                  return null;
                },
                onSaved: (valor) {
                  _nombreCapturado = valor!;
                },
              ),
              TextFormField(
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(label: Text('Cantidad')),
                initialValue: _cantidadCapturada.toString(),
                validator: (valor) {
                  if (valor == null ||
                      valor.isEmpty ||
                      int.tryParse(valor) == null ||
                      int.tryParse(valor)! <= 0) {
                    return 'Debe ser un valor válido positivo';
                  }
                  return null;
                },
                onSaved: (valor) {
                  _cantidadCapturada = int.parse(valor!);
                },
              ),
              const SizedBox(height: 10),
              DropdownButtonFormField<Categoria>(
                value: _categoriasSeleccionada,
                items: [
                  for (final micategoria in categorias.entries)
                    DropdownMenuItem(
                      value: micategoria.value,
                      child: Row(
                        children: [
                          Container(
                            width: 16,
                            height: 16,
                            color: micategoria.value.color,
                          ),
                          const SizedBox(width: 6),
                          Text(micategoria.value.titulo),
                        ],
                      ),
                    ),
                ],
                onChanged: (value) {
                  setState(() {
                    _categoriasSeleccionada = value!;
                  });
                },
              ),
              const SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  TextButton(
                    onPressed: _seEstaEnviando? null:() {
                      _formKey.currentState!.reset();
                    },
                    child: const Text('Limpiar datos'),
                  ),
                  const SizedBox(width: 10),
                  ElevatedButton(
                    onPressed: _seEstaEnviando? null: _guardarItem,
                    child: _seEstaEnviando? const SizedBox(width: 16, height: 16, child: CircularProgressIndicator(),):
                    const Text('Agregar item'),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}