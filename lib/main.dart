import 'package:flutter/material.dart';
import 'screens/home.dart';
import 'screens/energia.dart';
import 'screens/aceleracion.dart';
import 'screens/proteina.dart';
import 'screens/peliculas.dart';

void main() 
=> runApp(const Evaluacion());

class Evaluacion extends StatelessWidget {
  const Evaluacion({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Examen Flutter',
      theme: ThemeData(primarySwatch: Colors.indigo),
      home: const MainNavigation(),
    );
  }
}

class MainNavigation extends StatefulWidget {
  const MainNavigation({super.key});

  @override
  State<MainNavigation> createState() => _MainNavigationState();
}

class _MainNavigationState extends State<MainNavigation> {
  int _selectedIndex = 0;

  // Función para cambiar de pantalla desde cualquier lugar
  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    // Lista de pantallas importadas
    final List<Widget> screens = [
      HomeScreen(onNavigate: _onItemTapped), // Enviamos la función de navegación
      const EnergiaScreen(),
      const AceleracionScreen(),
      const ProteinaScreen(),
      const PeliculasScreen(),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text("App Ejercicios"),
        actions: [
          IconButton(
            icon: const Icon(Icons.info),
            onPressed: () => _showInfo(context),
          )
        ],
      ),
      body: screens[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Inicio"),
          BottomNavigationBarItem(icon: Icon(Icons.bolt), label: "Energía"),
          BottomNavigationBarItem(icon: Icon(Icons.speed), label: "Aceleración"),
          BottomNavigationBarItem(icon: Icon(Icons.fitness_center), label: "Proteína"),
          BottomNavigationBarItem(icon: Icon(Icons.movie), label: "Películas"),
        ],
      ),
    );
  }

  void _showInfo(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Ejercicios de Programación"),
        content: const Text("Programador: Juan Paz\nCarrera: Desarrollo de Software"),
        actions: [TextButton(onPressed: () => Navigator.pop(context), child: const Text("Cerrar"))],
      ),
    );
  }
}