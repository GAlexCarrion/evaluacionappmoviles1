import 'package:flutter/material.dart';

class EnergiaScreen extends StatelessWidget {
  const EnergiaScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final m = TextEditingController();
    final v = TextEditingController();

    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        children: [
          const Text("Cálculo Energía Cinética"),
          TextField(controller: m, decoration: const InputDecoration(labelText: "Masa (kg)")),
          TextField(controller: v, decoration: const InputDecoration(labelText: "Velocidad (m/s)")),
          ElevatedButton(
            onPressed: () {
              double vel = double.tryParse(v.text) ?? 0;
              if (vel == 0) {
                _alert(context, "El objeto está en reposo (energía = 0).");
              } else {
                double ec = 0.5 * double.parse(m.text) * (vel * vel);
                _alert(context, "Energía: ${ec.toStringAsFixed(2)} J");
              }
            },
            child: const Text("Calcular"),
          )
        ],
      ),
    );
  }

  void _alert(BuildContext context, String msg) {
    showDialog(context: context, builder: (c) => AlertDialog(content: Text(msg)));
  }
}