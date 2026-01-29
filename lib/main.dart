import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'controllers/locale_controller.dart';
import 'controllers/theme_controller.dart';
import 'controllers/hive_service.dart';
import 'package:localdatabase_master/helpers/app_pages.dart';
import 'package:localdatabase_master/helpers/routes.dart';
import 'package:localdatabase_master/helpers/themes.dart';
import 'package:localdatabase_master/helpers/translations.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await HiveService.init();

  Get.put(ThemeController(), permanent: true);
  Get.put(LocaleController(), permanent: true);

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final themeController = Get.find<ThemeController>();
    final localeController = Get.find<LocaleController>();

    return Obx(
      () => GetMaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Task Manager',
        theme: AppThemes.lightTheme,
        darkTheme: AppThemes.darkTheme,
        themeMode: themeController.currentTheme,
        translations: AppTranslations(),
        locale: localeController.currentLocale.value,
        fallbackLocale: const Locale('ar', 'SA'),
        initialRoute: AppRoutes.TASK,
        getPages: AppPages.pages,
      ),
    );
  }
}
