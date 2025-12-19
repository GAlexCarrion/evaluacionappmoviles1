import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  final Function(int) onNavigate;
  const HomeScreen({super.key, required this.onNavigate});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Text("Menú de Ejercicios", style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
          const SizedBox(height: 20),
          _buildBtn("Energía Cinética", 1, context),
          _buildBtn("Aceleración", 2, context),
          _buildBtn("Cálculo Proteína", 3, context),
          _buildBtn("Lista de Películas", 4, context),
        ],
      ),
    );
  }

  Widget _buildBtn(String label, int index, BuildContext context) {
    return Container(
      width: 250,
      margin: const EdgeInsets.all(8),
      child: ElevatedButton(
        onPressed: () => onNavigate(index), 
        child: Text(label),
      ),
    );
  }
}