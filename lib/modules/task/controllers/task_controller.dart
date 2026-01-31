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
  final isLoadingSync = false.obs;
  RxList<String> syncingTaskId = <String>[].obs;
  final TaskModel? task = Get.arguments;

  final titleController = TextEditingController();
  final descriptionController = TextEditingController();

  @override
  void onInit() {
    loadTasks();
    super.onInit();
  }

  Future<void> loadTasks() async {
    try {
      isLoading.value = true;
      await Future.delayed(const Duration(milliseconds: 300));
      tasks.value = await _storageService.loadTasks();
    } catch (e) {
      print("Load task Exception => $e");
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> toggleStatus(TaskModel task) async {
    if (!syncingTaskId.contains(task.id)) {
      syncingTaskId.add(task.id); // Start loading for this ID
    }
    try {
      final index = tasks.indexWhere((e) => e.id == task.id);
      if (index == -1) return;

      tasks[index] = tasks[index].copyWith(
        isCompleted: !tasks[index].isCompleted,
        isSynced: false,
        lastUpdated: DateTime.now(),
      );

      tasks.refresh();
      _storageService.saveTasks(tasks);
    } catch (e) {
      print("Toggle status exception ==> $e");
    } finally {
      syncingTaskId.clear(); // Stop loading
    }
  }

  Future<void> addTask(String title, String? description) async {
    try {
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
    } catch (e) {
      print("Add task exception: $e");
    }
  }

  void editTask({required String id, required String title, String? description}) {
    try {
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
    } catch (e) {
      print("Edit task exception: $e");
    }
  }

  Future<void> syncTasks() async {
    try {
      // 1. Filter for only unsynced tasks
      final unsyncedTasks = tasks.where((task) => !task.isSynced).toList();

      if (unsyncedTasks.isNotEmpty) {
        syncingTaskId.addAll(unsyncedTasks.map((e) => e.id).toList());
        isLoadingSync.value = true;

        // Simulate network delay
        await Future.delayed(const Duration(seconds: 3));

        // 2. Loop through the main list and update only the ones that were unsynced
        for (int i = 0; i < tasks.length; i++) {
          if (!tasks[i].isSynced) {
            tasks[i] = tasks[i].copyWith(isSynced: true, lastSyncedAt: DateTime.now());
          }
        }

        tasks.refresh();
        _storageService.saveTasks(tasks);
        isLoadingSync.value = false;

        Get.snackbar(
          "Success",
          "${unsyncedTasks.length} tasks synced successfully",
          backgroundColor: Colors.green,
          colorText: Colors.white,
        );
      } else {
        Get.snackbar(
          "Info",
          "All tasks are already up to date",
          backgroundColor: Colors.blue,
          colorText: Colors.white,
        );
      }
    } catch (e) {
      debugPrint("Exception syncTasks : $e");
    } finally {
      syncingTaskId.clear();
    }
  }

  Future<void> deleteTask(String id) async {
    try {
      // 1. Remove from the local observable list
      tasks.removeWhere((task) => task.id == id);

      // 2. Persist the change to storage
      await _storageService.saveTasks(tasks);

      Get.snackbar(
        "Deleted",
        "Task removed successfully",
        backgroundColor: Colors.redAccent,
        colorText: Colors.white,
      );
    } catch (e) {
      print("Delete task exception: $e");
    }
  }

  @override
  void onClose() {
    titleController.dispose();
    descriptionController.dispose();
    super.onClose();
  }
}
