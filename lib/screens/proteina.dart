import 'package:flutter/material.dart';

class ProteinaScreen extends StatefulWidget {
  const ProteinaScreen({super.key});

  @override
  State<ProteinaScreen> createState() => _ProteinaScreenState();
}

class _ProteinaScreenState extends State<ProteinaScreen> {
  final _pesoController = TextEditingController();
  bool _haceEjercicio = false;

  void _calcularProteina() {
    double peso = double.tryParse(_pesoController.text) ?? 0;
    double resultado;

    if (_haceEjercicio) {
      resultado = peso * 1.6;
    } else {
      resultado = peso * 0.8;
    }

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Resultado"),
        content: Text("Debes consumir ${resultado.toStringAsFixed(2)} gramos de proteína al día."),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("OK"),
          )
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: Column(
        children: [
          const Text("Calculadora de Proteína", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          const SizedBox(height: 20),
          TextField(
            controller: _pesoController,
            decoration: const InputDecoration(
              labelText: "Peso en kilogramos",
              border: OutlineInputBorder(),
            ),
            keyboardType: TextInputType.number,
          ),
          const SizedBox(height: 10),
          SwitchListTile(
            title: const Text("¿Haces ejercicio regularmente?"),
            subtitle: Text(_haceEjercicio ? "Sí" : "No"),
            value: _haceEjercicio,
            onChanged: (value) {
              setState(() {
                _haceEjercicio = value;
              });
            },
          ),
          const SizedBox(height: 20),
          ElevatedButton(
            onPressed: _calcularProteina,
            child: const Text("Calcular Proteína"),
          ),
        ],
      ),
    );
  }
}