import 'package:flutter/material.dart';
import 'package:clovera_app/providers/gestor_tareas.dart';
import 'package:clovera_app/models/tareas.dart';

class HomePage extends StatefulWidget {
  HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();

  final GestorTareas gestorTareas = GestorTareas();
}

class _HomePageState extends State<HomePage> {
  @override
  void initState() {
    super.initState();

    // Cargar las tareas guardadas al iniciar la app
    widget.gestorTareas.cargarTareas().then((_) {
      setState(() {}); // Actualiza la pantalla una vez cargadas
    });
  }

  // Método para mostrar el diálogo de nueva tarea
  void _mostrarDialogoNuevaTarea() {
    final tituloController = TextEditingController();
    final descripcionController = TextEditingController();

    // Mostramos el diálogo
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          backgroundColor: const Color(0xFF000000),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5)),
          title: const Text(
            'Nueva tarea',
            style: TextStyle(color: Color(0xFFE5E5DB)),
          ),
          content: SizedBox(
            width: double.maxFinite,
            // Usamos una columna para los campos de texto
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: tituloController,
                  style: const TextStyle(color: Colors.white),
                  decoration: const InputDecoration(
                    labelText: 'Título',
                    labelStyle: TextStyle(color: Colors.white70),
                    enabledBorder: UnderlineInputBorder(
                      borderSide: BorderSide(color: Colors.white38),
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: descripcionController,
                  style: const TextStyle(color: Colors.white),
                  // Campo para la descripción
                  decoration: const InputDecoration(
                    labelText: 'Descripción',
                    labelStyle: TextStyle(color: Colors.white70),
                    enabledBorder: UnderlineInputBorder(
                      borderSide: BorderSide(color: Colors.white38),
                    ),
                  ),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text(
                'Cancelar',
                style: TextStyle(color: Colors.white70),
              ),
            ),
            ElevatedButton(
              onPressed: () {
                final titulo = tituloController.text.trim();
                final descripcion = descripcionController.text.trim();

                if (titulo.isNotEmpty) {
                  setState(() {
                    widget.gestorTareas.agregarTarea(
                      Tarea(
                        titulo: titulo,
                        desctripcion: descripcion,
                        id: DateTime.now().toString(),
                      ),
                    );
                  });
                  Navigator.pop(context);
                }
              },
              style: ElevatedButton.styleFrom(backgroundColor: Colors.white),
              child: const Text(
                'Guardar',
                style: TextStyle(color: Colors.black),
              ),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [const Text('My Tasks')],
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.only(top: 15),
        child: ListView.builder(
          itemCount: widget.gestorTareas.tareas.length,
          itemBuilder: (context, index) {
            final tarea = widget.gestorTareas.tareas[index];
            return Container(
              margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 3),
              decoration: BoxDecoration(
                color: const Color(0xFF000000),
                borderRadius: BorderRadius.circular(5),
              ),
              child: ListTile(
                leading: Checkbox(
                  value: tarea.completada,
                  onChanged: (value) {
                    setState(() {
                      if (tarea.completada == false) {
                        widget.gestorTareas.marcarCompletada(tarea.id);
                      } else {
                        tarea.completada = false;
                      }
                    });
                  },
                  side: const BorderSide(color: Color(0xFFE5E5DB)),
                ),
                title: Text(
                  tarea.titulo,
                  style: const TextStyle(color: Color(0xFFE5E5DB)),
                ),
                subtitle: Text(
                  tarea.desctripcion,
                  style: const TextStyle(color: Color(0xFFE5E5DB)),
                ),
                trailing: IconButton(
                  onPressed: () {
                    setState(() {
                      widget.gestorTareas.eliminarTarea(tarea.id);
                    });
                  },
                  icon: const Icon(Icons.delete, color: Color(0xFFE5E5DB)),
                ),
              ),
            );
          },
        ),
      ),
      bottomNavigationBar: BottomAppBar(
        child: IconButton(
          onPressed: _mostrarDialogoNuevaTarea,
          icon: const Icon(Icons.add, size: 40, color: Colors.black),
        ),
      ),
    );
  }
}
