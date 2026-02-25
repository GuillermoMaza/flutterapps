import 'package:flutter/material.dart';

class EditarProducto extends StatefulWidget {
  final dynamic producto; 

  const EditarProducto({super.key, this.producto});

  @override
  State<EditarProducto> createState() => _EditarProductoState();
}

class _EditarProductoState extends State<EditarProducto> {
  // 1. Definimos los controladores para los campos de texto
  late TextEditingController _nombreController;
  late TextEditingController _precioController;

  @override
  void initState() {
    super.initState();
    // 2. Inicializamos los controladores con los datos que llegan por el widget
    // Usamos widget.producto para acceder a la propiedad de la clase de arriba
    _nombreController = TextEditingController(
      text: widget.producto != null ? widget.producto['nombre'].toString() : ''
    );
    _precioController = TextEditingController(
      text: widget.producto != null ? widget.producto['precio'].toString() : ''
    );
  }

  @override
  void dispose() {
    // 3. Importante limpiar los controladores para evitar fugas de memoria
    _nombreController.dispose();
    _precioController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Si no hay producto, mostramos un aviso
    if (widget.producto == null) {
      return const Center(child: Text("Seleccione un producto desde la lista."));
    }

    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: Column(
        children: [
          Text("Editando ID: ${widget.producto['id']}", 
               style: const TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(height: 20),
          TextField(
            controller: _nombreController,
            decoration: const InputDecoration(labelText: 'Nombre del Producto'),
          ),
          TextField(
            controller: _precioController,
            decoration: const InputDecoration(labelText: 'Precio'),
            keyboardType: TextInputType.number,
          ),
          const SizedBox(height: 30),
          ElevatedButton(
            onPressed: () {
              // Aquí harías tu petición HTTP POST/PUT para actualizar
              print("Guardando: ${_nombreController.text}");
            },
            child: const Text("Guardar Cambios"),
          )
        ],
      ),
    );
  }
}