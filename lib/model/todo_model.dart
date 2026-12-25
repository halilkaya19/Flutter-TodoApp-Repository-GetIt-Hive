import 'package:hive_ce/hive.dart';
import 'package:uuid/uuid.dart';

part 'todo_model.g.dart';

@HiveType(typeId: 0)
class TodoModel extends HiveObject {
  static const Uuid _uuid = Uuid();

  @HiveField(0)
  final String id;

  @HiveField(1)
  String todoName;

  @HiveField(2)
  bool isActives;

  @HiveField(3)
  DateTime createdAt;

  TodoModel({
    required this.id,
    required this.todoName,
    required this.isActives,
    required this.createdAt,
  });

  factory TodoModel.created({
    required String todoName,
    required DateTime createdAt,
  }) {
    return TodoModel(
      id: _uuid.v4(),
      todoName: todoName,
      isActives: false,
      createdAt: createdAt,
    );
  }

  @override
  String toString() {
    return 'TodoModel(id: $id, todoName: $todoName, isActives: $isActives, createdAt: $createdAt)';
  }
}
