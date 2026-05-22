import '../../domain/entities/task.dart';
class TaskModel extends Task {
  const TaskModel({required super.id, required super.title, required super.isCompleted});
  TaskModel copyWith({String? id, String? title, bool? isCompleted}) {
    return TaskModel(
      id: id ?? this.id,
      title: title ?? this.title,
      isCompleted: isCompleted ?? this.isCompleted,
    );
  }
}