import 'package:flutter/material.dart';
import 'package:todo_app/models/task_model.dart';

class FormScreen extends StatefulWidget {
  final TaskModel? task;
  const FormScreen({super.key, this.task});

  @override
  State<FormScreen> createState() => _FormScreenState();
}

class _FormScreenState extends State<FormScreen> {
  final _formKey = GlobalKey<FormState>();

  late TextEditingController titleController;
  late TextEditingController subtitleController;
  late TextEditingController descriptionController;

  @override
  void initState() {
    super.initState();

    titleController = TextEditingController(text: widget.task?.title ?? '');
    subtitleController = TextEditingController(
      text: widget.task?.subtitle ?? '',
    );
    descriptionController = TextEditingController(
      text: widget.task?.description ?? '',
    );
  }

  @override
  void dispose() {
    titleController.dispose();
    subtitleController.dispose();
    descriptionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final bool isEditing = widget.task != null;

    return Scaffold(
      appBar: AppBar(title: Text(isEditing ? "Editar tareas" : "Crear tarea"), centerTitle: true,),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextFormField(
                controller: titleController,
                decoration: InputDecoration(
                  labelText: 'Titulo de la tarea',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Escribe un titulo';
                  }
                  return null;
                },
              ),
              SizedBox(height: 16),

              TextFormField(
                controller: subtitleController,
                decoration: InputDecoration(
                  labelText: 'Subtitulo',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Escribe un subtitulo';
                  }
                  return null;
                },
              ),
              SizedBox(height: 16),

              TextFormField(
                controller: descriptionController,
                decoration: InputDecoration(
                  labelText: 'Description',
                  border: OutlineInputBorder(),
                ),
              ),
              SizedBox(height: 16),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Theme.of(context).colorScheme.primary,
                  foregroundColor: Theme.of(context).colorScheme.onSecondary,
                ),
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    final task = TaskModel(
                      title: titleController.text,
                      subtitle: subtitleController.text,
                      description: descriptionController.text,
                      creationDate: widget.task?.creationDate ?? DateTime.now(),
                      editDate: isEditing ? DateTime.now() : null
                    );
                    Navigator.pop(context, task);
                  }
                },
                child: Text(isEditing ? 'Guardar cambios' : 'Crear tarea'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
