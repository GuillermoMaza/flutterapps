import 'package:flutter/material.dart';
import 'package:admin/screens/registrar_producto.dart';
import 'package:admin/screens/ver_productos.dart';
import 'package:admin/screens/editar_producto.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  // 1. Índice para saber qué pantalla mostrar
  int _selectedIndex = 0;
  dynamic _productoAEditar;
  // 2. Lista de las 4 pantallas (puedes usar archivos separados después)

  // 3. Función para cambiar el índice
  void _onItemTapped(int index, [dynamic producto]) {
    setState(() {
      _selectedIndex = index;
      if (producto != null) {
        _productoAEditar = producto;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final List<Widget> _screens = [
      const RegistrarProducto(),
      // Pasamos la función al hijo
      VerProductos(cambiarPantalla: _onItemTapped),
      // Pasamos el producto al editor
      EditarProducto(producto: _productoAEditar),
    ];
    return Scaffold(
      appBar: AppBar(title: const Text('Mi App con Menu')),
      // 4. El cuerpo cambia según el índice seleccionado
      body: _screens[_selectedIndex],
      // 5. Definición del Drawer
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            const DrawerHeader(
              decoration: BoxDecoration(color: Colors.blue),
              child: Text(
                'Menú Principal',
                style: TextStyle(color: Colors.white, fontSize: 24),
              ),
            ),
            ListTile(
              leading: const Icon(Icons.home),
              title: const Text('Inicio'),
              onTap: () {
                _onItemTapped(0);
                Navigator.pop(context); // Luego cierras el drawer manualmente
              },
            ),
            ListTile(
              leading: const Icon(Icons.person),
              title: const Text('Productos'),
              onTap: () => _onItemTapped(1),
            ),
            ListTile(
              leading: const Icon(Icons.settings),
              title: const Text('Ajustes'),
              onTap: () => _onItemTapped(2),
            ),
            ListTile(
              leading: const Icon(Icons.message),
              title: const Text('Mensajes'),
              onTap: () => _onItemTapped(3),
            ),
          ],
        ),
      ),
    );
  }
}
