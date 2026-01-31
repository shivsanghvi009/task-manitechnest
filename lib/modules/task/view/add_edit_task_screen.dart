import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/task_controller.dart';

class AddEditTaskScreen extends GetView<TaskController> {
  @override
  Widget build(BuildContext context) {
    final controller = Get.find<TaskController>();

    if (controller.task != null) {
      controller.titleController.text = controller.task?.title ?? '';
      controller.descriptionController.text = controller.task?.description ?? '';
    }

    return Scaffold(
      appBar: AppBar(title: Text(controller.task == null ? 'Add Task' : 'Edit Task')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: controller.formKey,
          child: Column(
            children: [
              TextFormField(
                controller: controller.titleController,
                decoration: const InputDecoration(labelText: 'Title'),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return "Title is Required";
                  }
                  return null;
                },
              ),
              TextFormField(
                controller: controller.descriptionController,
                decoration: const InputDecoration(labelText: 'Description'),
                validator: (value) {
                  return null;
                },
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {
                  if (controller.formKey.currentState?.validate() ?? false) {
                    if (controller.task == null) {
                      controller.addTask(
                        controller.titleController.text,
                        controller.descriptionController.text,
                      );
                    } else {
                      controller.editTask(
                        id: controller.task!.id,
                        title: controller.titleController.text,
                        description: controller.descriptionController.text,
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
