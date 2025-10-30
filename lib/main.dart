import 'package:flutter/material.dart';
import 'package:clovera_app/onboarding.dart';
import 'package:clovera_app/home_page.dart';
import 'package:clovera_app/providers/gestor_tareas.dart';
import 'package:clovera_app/models/tareas.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final seed = const Color(0xFF000000);
    final cs = ColorScheme.fromSeed(seedColor: seed);

    return MaterialApp(
      debugShowCheckedModeBanner: false,

      // Definimos el theme de la aplicación
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: cs,
        scaffoldBackgroundColor: const Color(0xFFE5E5DB),
        fontFamily: 'Roboto',
        appBarTheme: AppBarTheme(
          backgroundColor: const Color(0xFFE5E5DB),
          foregroundColor: seed,
          elevation: 0,
        ),
        bottomAppBarTheme: BottomAppBarThemeData(
          color: const Color(0xFFE5E5DB),
          elevation: 0,
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: cs.primary,
            foregroundColor: cs.onPrimary,
            textStyle: const TextStyle(fontWeight: FontWeight.w600),
          ),
        ),
        textTheme: const TextTheme(
          bodyLarge: TextStyle(fontSize: 18, color: Colors.black),
          bodyMedium: TextStyle(fontSize: 16, color: Colors.black),
          titleLarge: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 35,
            color: Color(0xFF000000),
          ),
        ),
      ),

      // Seteamos la pantalla inicial en Onboarding (Actua como home)
      initialRoute: '/onboarding',

      // Definimos las rutas de navegación
      routes: {
        '/onboarding': (context) => Onboarding(),
        '/home': (context) => HomePage(),
      },
    );
  }
}
