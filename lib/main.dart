import 'package:flutter/material.dart';
import 'package:flutter_folder_base_template/data/hive_setup.dart';
import 'package:flutter_folder_base_template/data/local_storage_database.dart';
import 'package:flutter_folder_base_template/screen/home/home_page.dart';
import 'package:flutter_folder_base_template/utils/app_string.dart';
import 'package:flutter_folder_base_template/utils/themedata_ui.dart';
import 'package:get_it/get_it.dart';

final Localator = GetIt.instance;

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final todoHiveService = TodoHiveService();
  await todoHiveService.init();
  Localator.registerSingleton<LocalStorage>(HiveLocalStorage());
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: AppString.debugBarEnabled,
      title: AppString.MaterialappTitle,
      theme: AppLightTheme.instance.theme,
      home: const HomePage(),
    );
  }
}
