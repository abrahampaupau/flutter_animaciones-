// ============================================================
// Autor: Jose Abraham Cruz Sanchez
// Ejemplo de animación explícita en Flutter.
// Aquí el tamaño del contenedor se controla con AnimationController.
// ============================================================

import 'package:flutter/material.dart';

class ExplicitAnimationScreen extends StatefulWidget {
  // Se necesita estado porque la animación cambia con la interacción.
  const ExplicitAnimationScreen({super.key});

  @override
  State<ExplicitAnimationScreen> createState() =>
      _ExplicitAnimationScreenState();
}

class _ExplicitAnimationScreenState extends State<ExplicitAnimationScreen>
    with SingleTickerProviderStateMixin {
  // Controlador que administra el avance de la animación.
  late AnimationController _controller;

  // Animación que define el tamaño del contenedor.
  late Animation<double> _sizeAnimation;

  // Variable para saber si el cuadro ya está expandido.
  bool _isExpanded = false;

  @override
  void initState() {
    super.initState();

    // Se prepara el controlador con una duración de 2 segundos.
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    );

    // El tamaño comenzará en 100 y podrá crecer hasta 300.
    _sizeAnimation = Tween<double>(begin: 100, end: 300).animate(_controller);
  }

  @override
  void dispose() {
    // Se libera el controlador cuando la pantalla deja de usarse.
    _controller.dispose();
    super.dispose();
  }

  void _toggleAnimation() {
    // Este método decide si la animación avanza o regresa.
    if (_isExpanded) {
      _controller.reverse();
    } else {
      _controller.forward();
    }

    _isExpanded = !_isExpanded;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Animacion Explicita')),
      body: Center(
        child: GestureDetector(
          // Al tocar el contenedor se activa el cambio de tamaño.
          onTap: _toggleAnimation,
          child: AnimatedBuilder(
            // Este widget escucha la animación y reconstruye la interfaz.
            animation: _sizeAnimation,
            builder: (context, child) {
              return Container(
                width: _sizeAnimation.value,
                height: _sizeAnimation.value,
                color: Colors.purple,
                child: const Center(
                  child: Text(
                    'Toca aqui',
                    style: TextStyle(color: Colors.white, fontSize: 18),
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
