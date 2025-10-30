import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

class Onboarding extends StatelessWidget {
  const Onboarding({super.key});

  // Retornamos el Scaffold e insertamos la animación Lottie
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10.0),
            child: Column(
              children: [
                Lottie.asset(
                  'assets/animations/thingsdone.json',
                  width: 500,
                  height: 500,
                  repeat: true,
                  animate: true,
                  fit: BoxFit.contain,
                ),
                SizedBox(height: 100),
                // Texto de bienvenida
                Text(
                  'Get Things Done',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 35,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF000000),
                  ),
                ),
                SizedBox(height: 10),
                Text(
                  'Welcome to Clovera. Organize your tasks, prioritize what matters, and track your progress without distractions.',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Color(0xFF000000)),
                ),
              ],
            ),
          ),
        ),
      ),

      // Creamos una barra inferior con un botón y damos estilos
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(35.0),

        // Botón de navegación hacia el Home Page
        child: ElevatedButton(
          onPressed: () {
            // Navegamos a la ruta del Home Page
            Navigator.pushReplacementNamed(context, '/home');
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: Color(0xFF000000),
            padding: EdgeInsets.symmetric(vertical: 12),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
          ),
          child: Text('Get Started'),
        ),
      ),
    );
  }
}
