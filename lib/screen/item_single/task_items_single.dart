import 'package:flutter/material.dart';
import 'package:flutter_folder_base_template/helpers/sized_calculate.dart';
import 'package:flutter_folder_base_template/model/todo_model.dart';
import 'package:flutter_folder_base_template/screen/item_single/item_state_single/task_state_items_single.dart';

class TaskItemsSingle extends StatefulWidget {
  const TaskItemsSingle({super.key, required this.todos});
  final TodoModel todos;
  @override
  State<TaskItemsSingle> createState() => _TaskItemsSingleState();
}

class _TaskItemsSingleState extends TaskStateItemsSingle {
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: SizedCalculate.instance.itemsMargin,
      decoration: SingleItemsBoxDecoration(),
      child: ListTile(
        leading: Container(
          decoration: BoxDecoration(
            color: resolveStatusColor(
              activeColor: Colors.green,
              inactiveColor: Colors.white,
            ),
            border: Border.all(color: Colors.black, width: 1),
            borderRadius: BorderRadius.circular(20),
          ),
          child: InkWell(
            onTap: () {
              changeActives();
            },
            child: Icon(
              Icons.check,
              color: widget.todos.isActives ? Colors.black : Colors.transparent,
            ),
          ),
        ),
        title: widget.todos.isActives
            ? Text(widget.todos.todoName)
            : TextField(
                controller: todoName,
                onSubmitted: (String newtodo) {
                  submitEdit(newtodo);
                },
                decoration: InputDecoration(border: InputBorder.none),
              ),
      ),
    );
  }
}

class SingleItemsBoxDecoration extends BoxDecoration {
  SingleItemsBoxDecoration()
    : super(
        border: Border.all(width: 1, color: Colors.black),
        borderRadius: BorderRadius.circular(10),
      );
}
