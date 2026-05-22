import '../../domain/entities/task.dart';
import '../../domain/repositories/task_repository.dart';
import '../models/task_model.dart';
class TaskRepositoryImpl implements TaskRepository {
  final List<TaskModel> _tasks = [];
  @override
  Future<void> addTask(Task task) async => _tasks.add(TaskModel(id: task.id, title: task.title, isCompleted: task.isCompleted));
  @override
  Future<void> deleteTask(String id) async => _tasks.removeWhere((task) => task.id == id);
  @override
  Future<List<Task>> getTasks() async => _tasks;
  @override
  Future<void> toggleTask(String id) async {
    final index = _tasks.indexWhere((task) => task.id == id);
    if (index != -1) {
      final oldTask = _tasks[index];
      _tasks[index] = oldTask.copyWith(isCompleted: !oldTask.isCompleted);
    }
  }
}