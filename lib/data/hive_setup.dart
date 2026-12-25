import 'package:flutter_folder_base_template/model/todo_model.dart';
import 'package:hive_ce_flutter/adapters.dart';

class TodoHiveService {
  static const String _boxName = 'todos';
  Future<void> init() async {
    await Hive.initFlutter('database');
    if (!Hive.isAdapterRegistered(0)) {
      Hive.registerAdapter(TodoModelAdapter());
    }
    await Hive.openBox<TodoModel>(_boxName);
  }
  Box<TodoModel> get box => Hive.box<TodoModel>(_boxName);
}