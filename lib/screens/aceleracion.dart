import 'package:flutter/material.dart';

class AceleracionScreen extends StatelessWidget {
  const AceleracionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final vi = TextEditingController();
    final vf = TextEditingController();
    final t = TextEditingController();

    return Container(
      width: double.infinity,
      decoration: const BoxDecoration(
        image: DecorationImage(
          image: AssetImage("assets/fondo.jpg"), // IMAGEN LOCAL
          fit: BoxFit.cover,
          opacity: 0.2,
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const Text("Cálculo de Aceleración", style: TextStyle(fontSize: 20)),
            TextField(controller: vi, decoration: const InputDecoration(labelText: "V. Inicial (m/s)")),
            TextField(controller: vf, decoration: const InputDecoration(labelText: "V. Final (m/s)")),
            TextField(controller: t, decoration: const InputDecoration(labelText: "Tiempo (s)")),
            ElevatedButton(
              onPressed: () {
                double time = double.tryParse(t.text) ?? 0;
                if (time <= 0) {
                  _alert(context, "Error: el tiempo debe ser mayor a 0.");
                } else {
                  double res = (double.parse(vf.text) - double.parse(vi.text)) / time;
                  _alert(context, "Aceleración: ${res.toStringAsFixed(2)} m/s²");
                }
              },
              child: const Text("Calcular"),
            )
          ],
        ),
      ),
    );
  }

  void _alert(BuildContext context, String msg) {
    showDialog(context: context, builder: (c) => AlertDialog(content: Text(msg)));
  }
}