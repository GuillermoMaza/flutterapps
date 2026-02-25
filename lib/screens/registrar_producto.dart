import 'package:flutter/material.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;

class RegistrarProducto extends StatefulWidget {
  const RegistrarProducto({super.key});

  @override
  State<RegistrarProducto> createState() => _RegistrarProducto();
}

class _RegistrarProducto extends State<RegistrarProducto> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _nombreController = TextEditingController();
  final TextEditingController _categoriaController = TextEditingController();
  final TextEditingController _descripcionController = TextEditingController();
  final TextEditingController _precioController = TextEditingController();

  Future<void> _enviarDatos() async {
    final url = Uri.parse('http://localhost/app-flutter/index.php');
    try {
      final response = await http.post(
        url,
        body: {
          'insertar_producto': '',
          'nombre': _nombreController.text,
          'descripcion': _descripcionController.text,
          'categoria': _categoriaController.text,
          'precio': _precioController.text,
        },
      );
      if(response.statusCode == 200){
        print('respuesta del servidor ${response.body}');
        if(response.body == 'exito'){
          print('Se ha insertado la informacion correctamente');
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Producto generado'),
              backgroundColor: Colors.red,
              duration: Duration(seconds: 2),
            ),
          );
          _nombreController.text = '';
          _categoriaController.text = '';
          _descripcionController.text = '';
          _precioController.text = '';
        }
      }
    } catch (e) {
      print('Ocurrio un error ${e}');
    }
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Center(
        child: Container(
          constraints: BoxConstraints(maxWidth: 500),
          padding: const EdgeInsets.all(24),
          child: Form(
            key: _formKey,
            child: ListView(
              children: [
                TextFormField(
                  controller: _nombreController,
                  decoration: InputDecoration(
                    labelText: 'Nombre',
                    prefixIcon: Icon(Icons.abc, color: Colors.indigo),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Este campo es necesario";
                    }
                  },
                ),
                SizedBox(height: 10),
                TextFormField(
                  controller: _descripcionController,
                  decoration: InputDecoration(
                    labelText: 'Descripcion',
                    prefixIcon: Icon(
                      Icons.add_comment_rounded,
                      color: Colors.indigo,
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Este campo es necesario";
                    }
                  },
                ),
                SizedBox(height: 10),
                TextFormField(
                  controller: _categoriaController,
                  decoration: InputDecoration(
                    labelText: 'Categoria',
                    prefixIcon: Icon(
                      Icons.align_horizontal_right_sharp,
                      color: Colors.indigo,
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Este campo es necesario';
                    }
                  },
                ),
                SizedBox(height: 10),
                TextFormField(
                  controller: _precioController,
                  decoration: InputDecoration(
                    labelText: 'Precio',
                    prefixIcon: Icon(
                      Icons.monetization_on_outlined,
                      color: Colors.indigo,
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Este campo es necesario';
                    }
                  },
                ),
                SizedBox(height: 10),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.indigo,
                  ),
                  onPressed: () {
                    if (_formKey.currentState!.validate()) {
                      _enviarDatos();
                    }
                  },
                  child: Text(
                    'Registrar',
                    style: TextStyle(color: Colors.white),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
