import 'package:hive/hive.dart';

part 'task_model.g.dart';

@HiveType(typeId: 0)
class TaskModel extends HiveObject {
  @HiveField(0)
  String title;

  @HiveField(1)
  String description;

  @HiveField(2)
  String taskType;

  @HiveField(3)
  DateTime? dueDate;

  @HiveField(4)
  bool isCompleted;

  @HiveField(5)
  String priority;

  TaskModel({
    required this.title,
    required this.description,
    required this.taskType,
    this.dueDate,
    this.isCompleted = false,
    this.priority = 'Medium',
  });
}
