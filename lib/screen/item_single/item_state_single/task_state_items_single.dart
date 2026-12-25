import 'package:flutter/material.dart';
import 'package:flutter_folder_base_template/data/local_storage_database.dart';
import 'package:flutter_folder_base_template/main.dart';
import 'package:flutter_folder_base_template/screen/item_single/task_items_single.dart';

abstract class TaskStateItemsSingle extends State<TaskItemsSingle> {
  final TextEditingController todoName = TextEditingController();
  late LocalStorage db;

  @override
  void initState() {
    super.initState();
    todoName.text = widget.todos.todoName;
    db = Localator<LocalStorage>();
  }

  @override
  void didUpdateWidget(covariant TaskItemsSingle oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.todos.todoName != widget.todos.todoName) {
      todoName.text = widget.todos.todoName;
    }
  }

  @override
  void dispose() {
    todoName.dispose();
    super.dispose();
  }

  void changeActives() async {
    widget.todos.isActives = !widget.todos.isActives;
    await db.updateTaskModel(task: widget.todos);
    setState(() {});
  }

  Future<void> submitEdit(String value) async {
    final trimmed = value.trim();
    if (trimmed.isEmpty) {
      todoName.text = widget.todos.todoName;
      if (mounted) setState(() {});
      return;
    }

    widget.todos.todoName = trimmed;
    await db.updateTaskModel(task: widget.todos);
    if (!mounted) return;
    setState(() {});
  }

  Color resolveStatusColor({
    required Color activeColor,
    required Color inactiveColor,
  }) {
    return widget.todos.isActives ? activeColor : inactiveColor;
  }

  TextDecoration? resolveTextDecoration() {
    return widget.todos.isActives ? TextDecoration.lineThrough : null;
  }
}
