import 'package:flutter/material.dart';

// Pantalla 1: Bienvenida
class PantallaInicio extends StatelessWidget {
  const PantallaInicio({super.key});

  @override
  Widget build(BuildContext context) {
    // Uso Scaffold como estructura base de la pantalla
    return Scaffold(
      // AppBar con el título requerido
      appBar: AppBar(
        title: const Text('Bienvenido'),
        backgroundColor: Colors.blue[700],
        foregroundColor: Colors.white,
      ),
      // Center para centrar todo el contenido
      body: Center(
        // Column para organizar los widgets verticalmente
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center, // Centro verticalmente
          children: [
            // Texto de bienvenida
            const Text(
              'Hola! Bienvenido a la App Personal de Iben.',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),

            // espacio entre el texto y el botón
            const SizedBox(height: 30),

            // boton
            ElevatedButton(
              onPressed: () {
                // sin navegacion
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue[700],
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(
                  horizontal: 30,
                  vertical: 15,
                ),
              ),
              child: const Text('Ver mi perfil'),
            ),
          ],
        ),
      ),
    );
  }
}
