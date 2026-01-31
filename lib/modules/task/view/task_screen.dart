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
            onPressed: () async => await controller.syncTasks(),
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
            print("mansi : ${controller.syncingTaskId}");
            final task = controller.tasks[index];

            return Card(
              margin: const EdgeInsets.all(8),
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Obx(() {
                      print("mansi2 : ${controller.tasks[index].id}");
                      return controller.syncingTaskId.contains(controller.tasks[index].id)
                          ? Center(
                            child: Text(
                              "Please wait, your task is syncing...",
                              style: TextStyle(
                                color: Colors.blue,
                                fontWeight: FontWeight.w500,
                                fontSize: 14,
                              ),
                            ),
                          )
                          : Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                task.title,
                                style: const TextStyle(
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
                                style: TextStyle(
                                  color: syncColor(task),
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          );
                    }),
                    // Actions Column (Checkboxes and Buttons)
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
                        IconButton(
                          icon: const Icon(Icons.delete_outline, color: Colors.red),
                          onPressed: () => _showDeleteDialog(task.id),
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

  void _showDeleteDialog(String taskId) {
    Get.dialog(
      Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        child: Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20)),
          child: Column(
            mainAxisSize: MainAxisSize.min, // Wraps content height
            children: [
              // Icon Header
              Container(
                height: 60,
                width: 60,
                decoration: BoxDecoration(color: Colors.red.shade50, shape: BoxShape.circle),
                child: const Icon(Icons.delete_sweep, color: Colors.red, size: 30),
              ),
              const SizedBox(height: 20),

              // Title & Description
              const Text(
                "Delete Task?",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.black87),
              ),
              const SizedBox(height: 10),
              const Text(
                "Are you sure you want to delete this task? This will permanently remove it from your tracker.",
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.grey, fontSize: 14),
              ),
              const SizedBox(height: 25),

              // Action Buttons
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      style: OutlinedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        side: BorderSide(color: Colors.grey.shade300),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                      ),
                      onPressed: () => Get.back(),
                      child: const Text("Keep Task", style: TextStyle(color: Colors.black)),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        backgroundColor: Colors.red,
                        elevation: 0,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                      ),
                      onPressed: () {
                        Get.back();
                        controller.deleteTask(taskId);
                      },
                      child: const Text("Delete", style: TextStyle(color: Colors.white)),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
      barrierDismissible: true, // User can tap outside to cancel
    );
  }
}
