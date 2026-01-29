import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../modules/task/model/task_model.dart';

class StorageService {
  static const String _taskKey = 'tasks';

  Future<void> saveTasks(List<TaskModel> tasks) async {
    final prefs = await SharedPreferences.getInstance();
    final data = tasks.map((e) => jsonEncode(e.toJson())).toList();
    await prefs.setStringList(_taskKey, data);
  }

  Future<List<TaskModel>> loadTasks() async {
    final prefs = await SharedPreferences.getInstance();
    final data = prefs.getStringList(_taskKey);
    if (data == null) return [];

    return data.map((e) => TaskModel.fromJson(jsonDecode(e))).toList();
  }
}
