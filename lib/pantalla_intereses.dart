import 'package:flutter/material.dart';

// Pantalla 3: Intereses (Mascotas)
class PantallaIntereses extends StatelessWidget {
  const PantallaIntereses({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Mis Intereses'),
        backgroundColor: Colors.purple[700],
        foregroundColor: Colors.white,
      ),
      // Uso ListView para poder añadir mas secciones de intereses a futuro
      body: ListView(
        padding: const EdgeInsets.all(15.0),
        children: [
          // Titulo de la seccion de mascotas
          const Text(
            'Mis Mascotas',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Colors.purple,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 15),

          // Cuadrícula de 2x2 para las fotos
          GridView.count(
            crossAxisCount: 2,
            mainAxisSpacing: 10,
            crossAxisSpacing: 10,

            // para que el GridView funcione dentro de el ListView
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),

            children: const [
              PetCard(imagePath: 'assets/images/obi.jpeg', nombre: 'Obi'),
              PetCard(imagePath: 'assets/images/mima.jpeg', nombre: 'Mima'),
              PetCard(
                imagePath: 'assets/images/topanga.JPG',
                nombre: 'Topanga',
              ),
              PetCard(
                imagePath: 'assets/images/santiago.jpeg',
                nombre: 'Santiago',
              ),
            ],
          ),
        ],
      ),
    );
  }
}

// WIDGET REUTILIZABLE para la tarjeta de mascota
class PetCard extends StatelessWidget {
  final String imagePath;
  final String nombre;

  const PetCard({super.key, required this.imagePath, required this.nombre});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4.0,
      // ClipRRect para que la imagen tenga bordes redondeados
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch, // Estira los hijos
        children: [
          // La Imagen
          Expanded(
            child: Image.asset(
              imagePath,
              // BoxFit.cover asegura que la imagen llene el espacio
              // sin deformarse, recortando si es necesario
              fit: BoxFit.cover,
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Text(
              nombre,
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
          ),
        ],
      ),
    );
  }
}
