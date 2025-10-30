import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:clovera_app/models/tareas.dart';

// Creamos clase que almacena y gestiona las tareas
class GestorTareas {
  List<Tarea> _tareasLista = [];

  List<Tarea> get tareas => _tareasLista;

  void agregarTarea(Tarea tarea) {
    _tareasLista.add(tarea);
    guardarTareas(); // Guarda los cambios
  }

  void eliminarTarea(String id) {
    _tareasLista.removeWhere((tarea) => tarea.id == id);
    guardarTareas(); // Guarda los cambios
  }

  void marcarCompletada(String id) {
    for (var tarea in _tareasLista) {
      if (tarea.id == id) {
        tarea.completada = true;
        guardarTareas(); // Guarda los cambios
        break;
      }
    }
  }

  // Nuevo método para cargar tareas desde SharedPreferences
  Future<void> guardarTareas() async {
    final prefs = await SharedPreferences.getInstance();

    // Convertimos la lista de tareas en JSON
    List<Map<String, dynamic>> tareasMap = _tareasLista
        .map((item) => item.toJson())
        .toList();

    String tareasJson = jsonEncode(tareasMap);
    prefs.setString('tareas', tareasJson);
  }

  //Carga la lista de tareas desde SharedPreferences
  Future<void> cargarTareas() async {
    final prefs = await SharedPreferences.getInstance();

    String? tareasJson = prefs.getString('tareas');
    if (tareasJson != null) {
      List tareasDecodificadas = jsonDecode(tareasJson);

      _tareasLista = tareasDecodificadas
          .map((item) => Tarea.fromJson(item as Map<String, dynamic>))
          .toList();
    }
  }
}
