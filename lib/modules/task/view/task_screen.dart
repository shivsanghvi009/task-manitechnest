import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

import '../../../routes/app_routes.dart';
import '../controllers/task_controller.dart';

class TaskScreen extends GetView<TaskController> {
  final DateFormat dateFormat = DateFormat('dd MMM yyyy, hh:mm a');

  TaskScreen({super.key});

  String syncLabel(task) {
    if (task.lastSyncedAt == null) return 'Unsynced';
    if (task.isSynced) return 'Synced';
    return 'Dirty';
  }

  Color syncColor(task) {
    if (task.lastSyncedAt == null) return Colors.red;
    if (task.isSynced) return Colors.green;
    return Colors.orange;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Task Tracker'),
        actions: [
          IconButton(
            icon: const Text("Sync", style: TextStyle(color: Colors.black)),
            onPressed: controller.syncTasks,
          ),
        ],
      ),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        if (controller.tasks.isEmpty) {
          return const Center(child: Text('No task found'));
        }

        return ListView.builder(
          itemCount: controller.tasks.length,
          itemBuilder: (context, index) {
            final task = controller.tasks[index];

            return Card(
              margin: const EdgeInsets.all(8),
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          task.title,
                          style: TextStyle(
                            fontSize: 16,
                            color: Colors.black,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        if (task.description != null) Text(task.description ?? ''),
                        Text(
                          'Status: ${task.isCompleted ? 'Completed' : 'Pending'}',
                          style: TextStyle(
                            color: task.isCompleted ? Colors.green : Colors.orange,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        Text(
                          'Sync: ${syncLabel(task)}',
                          style: TextStyle(color: syncColor(task), fontWeight: FontWeight.w600),
                        ),
                        Text(
                          'Updated: ${dateFormat.format(task.lastUpdated)}',
                          style: const TextStyle(fontSize: 12),
                        ),
                      ],
                    ),
                    Column(
                      children: [
                        Checkbox(
                          value: task.isCompleted,
                          onChanged: (_) => controller.toggleStatus(task),
                        ),
                        IconButton(
                          icon: const Icon(Icons.edit),
                          onPressed:
                              () => Get.toNamed(AppRoutes.addEditTaskScreen, arguments: task),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            );
          },
        );
      }),
      floatingActionButton: FloatingActionButton(
        onPressed: () => Get.toNamed(AppRoutes.addEditTaskScreen),
        child: const Icon(Icons.add),
      ),
    );
  }
}
