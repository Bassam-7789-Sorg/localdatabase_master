import 'package:get/get.dart';
import 'package:localdatabase_master/helpers/routes.dart';
import 'package:localdatabase_master/views/category_list_page.dart';
import 'package:localdatabase_master/views/task_list_page.dart';
import 'package:localdatabase_master/views/settings_page.dart';

class AppPages {
  static final pages = [
    GetPage(name: AppRoutes.TASK, page: () => TaskPage()),
    GetPage(name: AppRoutes.CATEGORIES, page: () => CategoryListPage()),
    GetPage(name: AppRoutes.SETTINGS, page: () => SettingsPage()),
  ];
}
