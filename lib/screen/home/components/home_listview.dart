import 'package:flutter/material.dart';
import 'package:flutter_folder_base_template/model/todo_model.dart';
import 'package:flutter_folder_base_template/screen/item_single/task_items_single.dart';

class HomeListview extends StatelessWidget {
  const HomeListview({super.key, required this.liste, required this.onDelete});

  final List<TodoModel> liste;
  final ValueChanged<TodoModel> onDelete;

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: liste.length,
      itemBuilder: (context, index) {
        final item = liste[index];
        return Dismissible(
          key: Key(item.id),
          direction: DismissDirection.startToEnd,
          onDismissed: (_) => onDelete(item),
          child: TaskItemsSingle(todos: item),
        );
      },
    );
  }
}
