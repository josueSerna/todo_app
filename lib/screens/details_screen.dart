import 'package:flutter/material.dart';
import 'package:todo_app/screens/form_screen.dart';
import '../models/task_model.dart';

class DetailsScreen extends StatefulWidget {
  final TaskModel task;
  final int index;

  const DetailsScreen({
    super.key,
    required this.task,
    required this.index,
  });

  @override
  State<DetailsScreen> createState() => _DetailsScreenState();
}

class _DetailsScreenState extends State<DetailsScreen> {
  late TaskModel task;

  @override
  void initState() {
    super.initState();
    task = widget.task;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Detalle de la tareas"),
        centerTitle: true,

        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.pop(context, task);
          },
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Chip(label: Text("Titulo:")),
                const Padding(padding: EdgeInsets.all(10)),
                Text(task.title),
              ],
            ),

            Row(
              children: [
                const Chip(label: Text("Subtitulo:")),
                const Padding(padding: EdgeInsets.all(10)),
                Text(task.subtitle),
              ],
            ),

            Row(
              children: [
                const Chip(label: Text("Descripcion:")),
                const Padding(padding: EdgeInsets.all(10)),
                Text(task.description),
              ],
            ),

            const SizedBox(height: 30),

            Center(
              child: Text(
                'Fecha de creacion: ${formatDate(task.creationDate)}',
              ),
            ),

            const SizedBox(height: 30),

            if (task.editDate != null)
              Center(
                child: Text(
                  'Fecha de edición: ${formatDate(task.editDate!)}',
                ),
              ),

            const SizedBox(height: 50),

            Row(
              children: [
                const SizedBox(width: 100),

                TextButton(
                  onPressed: () async {
                    final updateTask = await Navigator.push<TaskModel>(
                      context,
                      MaterialPageRoute(
                        builder: (context) => FormScreen(task: task),
                      ),
                    );

                    if (updateTask != null) {
                      setState(() {
                        task = updateTask;
                      });
                    }
                  },
                  child: const Text("Editar"),
                ),

                const SizedBox(width: 50),

                TextButton(
                  onPressed: () {
                    showDialog(
                      context: context,
                      builder: (context) {
                        return AlertDialog(
                          title: const Text("Eliminar"),
                          content: const Text(
                            "¿Seguro que quieres eliminar esta tarea?",
                          ),
                          actions: [
                            TextButton(
                              onPressed: () {
                                Navigator.pop(context);
                                Navigator.pop(context, widget.index); 
                              },
                              child: const Text('Eliminar'),
                            ),
                            TextButton(
                              onPressed: () {
                                Navigator.pop(context);
                              },
                              child: const Text('Cancelar'),
                            ),
                          ],
                        );
                      },
                    );
                  },
                  child: const Text("Eliminar"),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

String formatDate(DateTime date) {
  return '${date.day.toString().padLeft(2, '0')}/'
      '${date.month.toString().padLeft(2, '0')}/'
      '${date.year} '
      '${date.hour.toString().padLeft(2, '0')}:'
      '${date.minute.toString().padLeft(2, '0')}';
}
