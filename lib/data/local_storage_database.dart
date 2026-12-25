import 'package:flutter/foundation.dart';
import 'package:flutter_folder_base_template/model/todo_model.dart';
import 'package:hive_ce_flutter/hive_ce_flutter.dart';

abstract class LocalStorage {
  Future<void> addTaskModel({required TodoModel task});
  Future<TodoModel?> getTask({required String id});
  Future<List<TodoModel>> allTasklist();
  Future<void> deleteTaskModel({required TodoModel task});
  Future<void> updateTaskModel({required TodoModel task});
}

class HiveLocalStorage extends LocalStorage {
  late Box<TodoModel> _box;

  HiveLocalStorage() {
    _box = Hive.box<TodoModel>("todos");
  }

  @override
  Future<void> addTaskModel({required TodoModel task}) async {
    await _box.put(task.id, task);
  }

  @override
  Future<List<TodoModel>> allTasklist() async {
    return _box.values.cast<TodoModel>().toList();
  }


  @override
  Future<void> deleteTaskModel({required TodoModel task}) async {
    await task.delete();
  }

  @override
  Future<TodoModel?> getTask({required String id}) async {
    if (_box.containsKey(id)) {
      return _box.get(id);
    } else {
      return null;
    }
  }

  @override
  Future<void> updateTaskModel({required TodoModel task}) async {
    await task.save();
  }

  ValueListenable<Box<TodoModel>> listenToTask() {
    return _box.listenable();
  }
}
