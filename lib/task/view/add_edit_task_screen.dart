import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/task_controller.dart';
import '../model/task_model.dart';

class AddEditTaskScreen extends StatelessWidget {
  final TaskModel? task = Get.arguments;

  final titleController = TextEditingController();
  final descriptionController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<TaskController>();

    if (task != null) {
      titleController.text = task!.title;
      descriptionController.text = task!.description ?? '';
    }

    return Scaffold(
      appBar: AppBar(title: Text(task == null ? 'Add Task' : 'Edit Task')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: controller.formKey,
          child: Column(
            children: [
              TextFormField(
                controller: titleController,
                decoration: const InputDecoration(labelText: 'Title'),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return "Title is Required";
                  }
                  return null;
                },
              ),
              TextFormField(
                controller: descriptionController,
                decoration: const InputDecoration(labelText: 'Description'),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return "Description is Required";
                  }
                  return null;
                },
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {
                  if (controller.formKey.currentState?.validate() ?? false) {
                    if (task == null) {
                      controller.addTask(titleController.text, descriptionController.text);
                    } else {
                      controller.editTask(
                        id: task!.id,
                        title: titleController.text,
                        description: descriptionController.text,
                      );
                    }
                    Get.back();
                  }
                },
                child: const Text('Save'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
