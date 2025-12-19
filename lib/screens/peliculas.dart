import 'package:flutter/material.dart';
import 'dart:convert';

class PeliculasScreen extends StatelessWidget {
  const PeliculasScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Cartelera de Películas")),
      body: FutureBuilder(
        // Cargamos el archivo JSON local que contiene las rutas al enlace externo
        future: DefaultAssetBundle.of(context).loadString('assets/data/peliculas3.json'),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return const Center(child: Text("Error al cargar los datos"));
          }

          final Map<String, dynamic> data = json.decode(snapshot.data.toString());
          final List<dynamic> peliculas = data['peliculas'];

          return ListView.builder(
            itemCount: peliculas.length,
            itemBuilder: (context, index) {
              final movie = peliculas[index];

              return Card(
                elevation: 3,
                margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                child: Padding(
                  padding: const EdgeInsets.all(10),
                  child: Row(
                    children: [
                      // DATO 1: IMAGEN (Proveniente del enlace de GitHub indicado)
                      ClipRRect(
                        borderRadius: BorderRadius.circular(10),
                        child: Image.network(
                          movie['imagen'], // URL: https://raw.githubusercontent.com/...
                          width: 90,
                          height: 130,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) => 
                            const Icon(Icons.broken_image, size: 90),
                        ),
                      ),
                      const SizedBox(width: 15),
                      // COLUMNA PARA LOS OTROS 2 DATOS
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // DATO 2: TÍTULO
                            Text(
                              movie['titulo'],
                              style: const TextStyle(
                                fontSize: 18, 
                                fontWeight: FontWeight.bold,
                                color: Colors.blueAccent
                              ),
                            ),
                            const SizedBox(height: 10),
                            // DATO 3: GÉNEROS (Unimos la lista de géneros en un string)
                            Text(
                              "Géneros: ${movie['genero'].join(', ')}",
                              style: const TextStyle(
                                fontSize: 14, 
                                color: Colors.black87
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}