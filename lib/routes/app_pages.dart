import 'package:get/get.dart';

import '../modules/task/bindings/task_binding.dart';
import '../modules/task/view/add_edit_task_screen.dart';
import '../modules/task/view/task_screen.dart';
import 'app_routes.dart';

class AppPages {
  static const initial = AppRoutes.taskScreen;

  static final routes = [
    GetPage(name: AppRoutes.taskScreen, page: () => TaskScreen(), binding: TaskBinding()),
    GetPage(name: AppRoutes.addEditTaskScreen, page: () => AddEditTaskScreen()),
  ];
}
