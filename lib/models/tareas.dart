import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
import 'package:flutter/material.dart';

// Creamos modelo de datos para las tareas
class Tarea {
  String titulo;
  String desctripcion;
  bool completada;
  final String id;

  Tarea({
    required this.titulo,
    required this.desctripcion,
    this.completada = false,
    required this.id,
  });

  // Convierte Tarea -> JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'titulo': titulo,
      'desctripcion': desctripcion,
      'completada': completada,
    };
  }

  // Convierte JSON -> Tarea
  factory Tarea.fromJson(Map<String, dynamic> json) {
    return Tarea(
      id: json['id'],
      titulo: json['titulo'],
      desctripcion: json['desctripcion'] ?? '',
      completada: json['completada'] ?? false,
    );
  }
}
