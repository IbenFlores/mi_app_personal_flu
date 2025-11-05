// lib/main.dart
import 'package:flutter/material.dart';

// 1. Importa los archivos de las pantallas que creaste
// Asegúrate que el nombre 'mi_app_personal' coincida con el nombre de tu proyecto
import 'package:mi_app_personal_flu/pantalla_inicio.dart';
// ignore: unused_import
import 'package:mi_app_personal_flu/pantalla_perfil.dart';
// ignore: unused_import
import 'package:mi_app_personal_flu/pantalla_intereses.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Mi App Personal en flutter',

      //home: const PantallaInicio(),
      //home: const PantallaPerfil(),
      home: const PantallaIntereses(),
    );
  }
}
