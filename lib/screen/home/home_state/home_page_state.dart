import 'package:flutter/material.dart';
import 'package:flutter_folder_base_template/data/local_storage_database.dart';
import 'package:flutter_folder_base_template/main.dart';
import 'package:flutter_folder_base_template/model/todo_model.dart';
import 'package:flutter_folder_base_template/screen/home/home_page.dart';

abstract class homePageState extends State<HomePage> {
  List<TodoModel> mainlist = [];
  late LocalStorage db;

  @override
  void initState() {
    super.initState();
    db = Localator<LocalStorage>();
    getAllList();
  }

  Future<void> removeMainListitems(TodoModel data) async {
    mainlist.removeWhere((item) => item.id == data.id);
    if (mounted) {
      setState(() {});
    }
    await db.deleteTaskModel(task: data);
  }

  addMainListItem(TodoModel data) async {
    mainlist.add(data);
    await db.addTaskModel(task: data);
  }

  getAllList() async {
    mainlist = await db.allTasklist();
    if (mounted) {
      setState(() {});
    }
  }
}
