import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:uuid/uuid.dart';

import '../../../service/storage_service.dart';
import '../model/task_model.dart';

class TaskController extends GetxController {
  final StorageService _storageService = StorageService();
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  final tasks = <TaskModel>[].obs;
  final isLoading = false.obs;

  @override
  void onInit() {
    loadTasks();
    super.onInit();
  }

  Future<void> loadTasks() async {
    isLoading.value = true;
    await Future.delayed(const Duration(milliseconds: 300));
    tasks.value = await _storageService.loadTasks();
    isLoading.value = false;
  }

  void addTask(String title, String? description) {
    final task = TaskModel(
      id: const Uuid().v4(),
      title: title,
      description: description,
      isCompleted: false,
      isSynced: false,
      lastUpdated: DateTime.now(),
      lastSyncedAt: null,
    );

    tasks.add(task);
    _storageService.saveTasks(tasks);
  }

  void editTask({required String id, required String title, String? description}) {
    final index = tasks.indexWhere((e) => e.id == id);
    if (index == -1) return;

    tasks[index] = tasks[index].copyWith(
      title: title,
      description: description,
      isSynced: false,
      lastUpdated: DateTime.now(),
    );

    tasks.refresh();
    _storageService.saveTasks(tasks);
  }

  void toggleStatus(TaskModel task) {
    final index = tasks.indexWhere((e) => e.id == task.id);
    if (index == -1) return;

    tasks[index] = tasks[index].copyWith(
      isCompleted: !tasks[index].isCompleted,
      isSynced: false,
      lastUpdated: DateTime.now(),
    );

    tasks.refresh();
    _storageService.saveTasks(tasks);
  }

  Future<void> syncTasks() async {
    if (tasks.isNotEmpty) {
      isLoading.value = true;
      await Future.delayed(const Duration(seconds: 3));

      for (int i = 0; i < tasks.length; i++) {
        tasks[i] = tasks[i].copyWith(isSynced: true, lastSyncedAt: DateTime.now());
      }

      tasks.refresh();
      _storageService.saveTasks(tasks);
      isLoading.value = false;
    } else {
      Get.snackbar(
        "Error",
        "No any task found for sync",
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    }
  }
}
