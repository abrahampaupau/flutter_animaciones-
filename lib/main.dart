// ============================================================
// Autor: Jose Abraham Cruz Sanchez
// Archivo principal del proyecto de animaciones en Flutter.
// Desde aquí se inicia la app y se muestra el menú principal.
// ============================================================

import 'package:flutter/material.dart';
import 'Animaciones/Implicitas_screen/implicita_animation_example.dart';
import 'Animaciones/Explicitas_screen/explicita_animation_example.dart';

void main() {
  // Punto de entrada de la aplicación.
  runApp(const AnimacionesApp());
}

class AnimacionesApp extends StatelessWidget {
  // Este widget representa la configuración general de la app.
  const AnimacionesApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      // Aquí se define el nombre, el tema y la pantalla inicial.
      title: 'Demo de Animaciones',
      theme: ThemeData(primarySwatch: Colors.indigo),
      home: const HomeScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class HomeScreen extends StatelessWidget {
  // Pantalla inicial con acceso a los dos ejemplos de animación.
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Animaciones en Flutter')),
      body: Center(
        child: Column(
          // Se acomodan los botones al centro para que el menú se vea claro.
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              child: const Text('Animación Implícita'),
              onPressed: () {
                // Abre la pantalla donde la animación ocurre automáticamente.
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const ImplicitaAnimationExample(),
                  ),
                );
              },
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              child: const Text('Animación Explícita'),
              onPressed: () {
                // Abre la pantalla donde la animación usa un controlador manual.
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const ExplicitAnimationScreen(),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
