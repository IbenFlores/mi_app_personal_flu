import 'package:flutter/material.dart';

// Pantalla 2: Perfil Personal
class PantallaPerfil extends StatelessWidget {
  const PantallaPerfil({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Mi Perfil'),
        backgroundColor: Colors.green[700],
        foregroundColor: Colors.white,
      ),
      // Uso padding para los bordes
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        // Column para la organizacion vertical
        child: Column(
          children: [
            // Imagen de perfil desde local
            const CircleAvatar(
              radius: 80,
              backgroundImage: AssetImage('assets/images/mi_foto.jpeg'),
            ),
            const SizedBox(height: 20),

            // Nombre y descripción
            const Text(
              'Hola soy Iben Flores Polanco',
              style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            const Text(
              'Estudiante de Ingeniería con muchos animales', // <-- CAMBIA ESTO
              style: TextStyle(
                fontSize: 18,
                fontStyle: FontStyle.italic,
                color: Colors.grey,
              ),
              textAlign: TextAlign.center,
            ),

            // Separador visual
            const Divider(height: 40, thickness: 1, indent: 20, endIndent: 20),

            // --- Información de contacto (usando Fila y Íconos) ---

            // Fila (Row) para Correo
            const Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.email_outlined, color: Colors.green),
                SizedBox(width: 10),
                Text(
                  'ifloresp@ulasalle.edu.pe',
                  style: TextStyle(fontSize: 16),
                ),
              ],
            ),
            const SizedBox(height: 10),

            // Fila (Row) para Teléfono
            const Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.phone_outlined, color: Colors.green),
                SizedBox(width: 10),
                Text(
                  '+51 987 654 321', // <-- CAMBIA ESTO
                  style: TextStyle(fontSize: 16),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
