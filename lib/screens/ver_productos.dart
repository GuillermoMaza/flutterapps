import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class VerProductos extends StatefulWidget {
  final Function(int,dynamic) cambiarPantalla;
  const VerProductos({super.key,required this.cambiarPantalla});

  @override
  State<VerProductos> createState() => _VerProductosState();
}

class _VerProductosState extends State<VerProductos> {

  

  // 1. Función para obtener los datos del PHP
  Future<List<dynamic>> obtenerProductos() async {
    final url = Uri.parse(
      'http://localhost/app-flutter/index.php?leer_productos',
    ); // Asegúrate de que tu PHP responda a esta petición

    try {
      final response = await http.get(url);

      if (response.statusCode == 200) {
        return json.decode(response.body); // Retorna la lista de productos
      } else {
        throw Exception('Error al cargar productos');
      }
    } catch (e) {
      throw Exception('Error de conexión: $e');
    }
  }

  Future<void> _enviarDatos(id) async {
    final url = Uri.parse('http://localhost/app-flutter/index.php');
    try {
      final response = await http.post(
        url,
        body: {
          'delete_producto': '',
          'id_producto': id,
        },
      );
      if (response.statusCode == 200) {
        print('respuesta del servidor ${response.body}');
        if (response.body == 'exito') {
          print('Se ha borrado correctamente');
          setState(() {

          });
        }
      } else {
        print('Error en el servidor ${response.statusCode}');
      }
    } catch (e) {
      print('Ocurrio un error: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const Padding(
          padding: EdgeInsets.all(16.0),
          child: Text(
            'Lista de Productos',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
        ),
        Expanded(
          child: FutureBuilder<List<dynamic>>(
            future: obtenerProductos(), // Llamamos a la función
            builder: (context, snapshot) {
              // Mientras carga...
              if (snapshot.connectionState == ConnectionState.waiting) {
                return const Center(child: CircularProgressIndicator());
              }

              // Si hay un error...
              if (snapshot.hasError) {
                return Center(child: Text('Error: ${snapshot.error}'));
              }

              // Si no hay datos...
              if (!snapshot.hasData || snapshot.data!.isEmpty) {
                return const Center(
                  child: Text('No hay productos registrados'),
                );
              }

              // 2. Si todo está bien, construimos la tabla
              final productos = snapshot.data!;

              return SingleChildScrollView(
                scrollDirection: Axis.vertical,
                child: SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: DataTable(
                    columns: const [
                      DataColumn(label: Text('Nombre')),
                      DataColumn(label: Text('Categoría')),
                      DataColumn(label: Text('Precio')),
                      DataColumn(label: Text('Ver')),
                      DataColumn(label: Text('Eliminar')),
                      DataColumn(label: Text('Editar')),
                    ],
                    // 3. Mapeamos la lista de JSON a filas de DataRow
                    rows: productos.map((producto) {
                      return DataRow(
                        cells: [
                          DataCell(Text(producto['nombre'].toString())),
                          DataCell(Text(producto['categoria'].toString())),
                          DataCell(Text('\$${producto['precio']}')),
                          DataCell(
                            ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                iconColor: Colors.white,
                                backgroundColor: Colors.blue
                              ),
                              onPressed: () {},
                              child: Icon(Icons.remove_red_eye_sharp),
                            )
                          ),
                          DataCell(
                            ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                iconColor: Colors.white,
                                backgroundColor: Colors.red
                              ),      
                              onPressed: () {
                                  _enviarDatos(producto['id'].toString());
                              },
                              child: Icon(Icons.delete),
                            ),
                          ),
                          DataCell(
                            ElevatedButton(
                              style: ElevatedButton.styleFrom(

                                backgroundColor: Colors.yellow
                              ),
                              onPressed: () {
                                //Aqui es donde quiero que cambie de pantalla por la vista de editar
                                widget.cambiarPantalla(2,producto);
                              },
                              child: Icon(Icons.edit),
                            ),
                          ),
                        ],
                      );
                    }).toList(),
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
