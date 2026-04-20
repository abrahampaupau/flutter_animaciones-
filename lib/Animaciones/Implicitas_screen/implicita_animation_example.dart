// ============================================================
// Autor: Jose Abraham Cruz Sanchez
// Ejemplo de animación implícita en Flutter.
// En esta pantalla el cuadro cambia de tamaño y color al tocarlo.
// ============================================================

import 'package:flutter/material.dart';

class ImplicitaAnimationExample extends StatefulWidget {
  // Se usa StatefulWidget porque hay un valor que cambia en pantalla.
  const ImplicitaAnimationExample({super.key});

  @override
  State<ImplicitaAnimationExample> createState() =>
      ImplicitaAnimationExampleState();
}

class ImplicitaAnimationExampleState extends State<ImplicitaAnimationExample> {
  // Esta variable indica si el contenedor está en su versión grande o pequeña.
  bool _big = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Animacion implicita')),
      body: Center(
        child: GestureDetector(
          // Cada toque cambia el valor y provoca que Flutter redibuje la vista.
          onTap: () {
            setState(() {
              _big = !_big;
            });
          },
          child: AnimatedContainer(
            // AnimatedContainer hace la transición sin usar un controlador manual.
            duration: const Duration(seconds: 1),
            curve: Curves.easeInOut,
            width: _big ? 200 : 100,
            height: _big ? 200 : 100,
            color: _big ? Colors.blue : Colors.orange,
            child: const Center(
              child: Text(
                'Toca aqui',
                style: TextStyle(color: Colors.white),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
