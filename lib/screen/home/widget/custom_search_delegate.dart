import 'package:flutter/material.dart';
import 'package:flutter_folder_base_template/model/todo_model.dart';
import 'package:flutter_folder_base_template/screen/item_single/task_items_single.dart';

class CustomSearchDelegate extends SearchDelegate {
  final List<TodoModel> allTaskList;
  final Future<void> Function(TodoModel task) onDelete;

  CustomSearchDelegate({required this.onDelete, required this.allTaskList});

  @override
  List<Widget>? buildActions(BuildContext context) {
    return [
      IconButton(
        onPressed: () {
          if (query.isNotEmpty) {
            query = '';
            showSuggestions(context);
          }
        },
        icon: const Icon(Icons.clear),
      ),
    ];
  }

  @override
  Widget? buildLeading(BuildContext context) {
    return IconButton(
      onPressed: () => close(context, null),
      icon: const Icon(Icons.arrow_back_ios),
    );
  }

  List<TodoModel> _filterTasks() {
    final trimmedQuery = query.trim().toLowerCase();
    if (trimmedQuery.isEmpty) return allTaskList;
    return allTaskList
        .where((gorev) => gorev.todoName.toLowerCase().contains(trimmedQuery))
        .toList();
  }

  Widget _buildTaskList(List<TodoModel> filteredList, String emptyMessage) {
    if (filteredList.isEmpty) {
      return Center(child: Text(emptyMessage));
    }

    return ListView.builder(
      itemCount: filteredList.length,
      itemBuilder: (context, index) {
        final item = filteredList[index];
        return Dismissible(
          key: ValueKey(item.id),
          direction: DismissDirection.startToEnd,
          onDismissed: (_) {
            allTaskList.removeWhere((task) => task.id == item.id);
            onDelete(item);
          },
          child: TaskItemsSingle(todos: item),
        );
      },
    );
  }

  @override
  Widget buildResults(BuildContext context) {
    return _buildTaskList(_filterTasks(), 'Aranılan Kelime Bulunamadı');
  }

  @override
  Widget buildSuggestions(BuildContext context) {
    if (query.trim().isEmpty) {
      return const Center(child: Text('Aramak için bir kelime yazın'));
    }
    return _buildTaskList(_filterTasks(), 'Aranılan Kelime Bulunamadı');
  }
}
