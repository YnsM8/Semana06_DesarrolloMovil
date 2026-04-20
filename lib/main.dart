import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart'; // Importación clave generada por FlutterFire

// Importación de tus pantallas
import 'productos_screen.dart';
import 'clientes_screen.dart';
import 'proveedores_screen.dart';

void main() async {
  // 1. Aseguramos que los widgets de Flutter estén listos
  WidgetsFlutterBinding.ensureInitialized();

  // 2. Inicializamos Firebase con las opciones de tu proyecto
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  // 3. Arrancamos la app
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Gestión de Tienda',
      theme: ThemeData(primarySwatch: Colors.indigo),
      home: const BottomNav(),
    );
  }
}

class BottomNav extends StatefulWidget {
  const BottomNav({super.key});

  @override
  State<BottomNav> createState() => _BottomNavState();
}

class _BottomNavState extends State<BottomNav> {
  int _selectedIndex = 0;

  final List<Widget> _screens = const [
    ProductosScreen(),
    ClientesScreen(),
    ProveedoresScreen(),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        selectedItemColor: Colors.indigo,
        unselectedItemColor: Colors.grey,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.shopping_cart),
            label: "Productos",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.people),
            label:
                "Empleados", // Cambiado a Empleados según la colección del código
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.local_shipping),
            label: "Proveedores",
          ),
        ],
      ),
    );
  }
}
