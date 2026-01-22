import 'package:flutter/material.dart';
import 'package:todo_app/models/task_model.dart';
import 'package:todo_app/screens/details_screen.dart';
import 'package:todo_app/screens/form_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<TaskModel> taskList = [];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Organizador de tareas")),
      body: ListView.builder(
        itemCount: taskList.length,
        itemBuilder: (context, index) {
          final task = taskList[index];

          return Card(
            child: ListTile(
              title: Text(task.title),
              subtitle: Text(task.description),
              leading: Icon(Icons.task),
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  IconButton(
                    onPressed: () async {
                      final updateTask = await Navigator.push<TaskModel>(
                        context,
                        MaterialPageRoute(
                          builder: (_) => FormScreen(task: task),
                        ),
                      );
                      if (updateTask != null) {
                        setState(() {
                          taskList[index] = updateTask;
                        });
                      }
                    },
                    icon: Icon(Icons.edit),
                  ),
                  IconButton(
                    onPressed: () {
                      showDialog(
                        context: context,
                        builder: (context) {
                          return AlertDialog(
                            title: Text("Elimar"),
                            content: Text(
                              "¿Seguro que quieres eliminar esta tarea?",
                            ),
                            actions: [
                              TextButton(
                                onPressed: () {
                                  setState(() {
                                    taskList.removeAt(index);
                                  });
                                  Navigator.pop(context);
                                },
                                child: Text('Eliminar'),
                              ),
                              TextButton(
                                onPressed: () {
                                  Navigator.pop(context);
                                },
                                child: Text('Cancelar'),
                              ),
                            ],
                          );
                        },
                      );
                    },
                    icon: Icon(Icons.delete),
                  ),
                ],
              ),

              onTap: () async {
                final result = await Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) =>
                        DetailsScreen(task: task, index: index),
                  ),
                );
                if (result == null) return;

                setState(() {
                  if (result is int) {
                    taskList.removeAt(result);
                  } else if (result is TaskModel) {
                    taskList[index] = result;
                  }
                });
              },
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Theme.of(context).colorScheme.primary,
        foregroundColor: Theme.of(context).colorScheme.onSecondary,
        child: Icon(Icons.add),
        onPressed: () async {
          final newTask = await Navigator.push<TaskModel>(
            context,
            MaterialPageRoute(builder: (context) => FormScreen()),
          );

          if (newTask != null) {
            setState(() {
              taskList.add(newTask);
            });
          }
        },
      ),
    );
  }
}
