import 'package:bloc/bloc.dart';
import 'task_event.dart';
import 'task_state.dart';
import '../../domain/usecases/get_tasks.dart';
import '../../domain/usecases/add_task.dart';
import '../../domain/usecases/delete_task.dart';
import '../../domain/usecases/toggle_task.dart';
import '../../domain/entities/task.dart';
import 'package:uuid/uuid.dart';

class TaskBloc extends Bloc<TaskEvent, TaskState> {
  final GetTasks getTasks;
  final AddTask addTask;
  final DeleteTask deleteTask;
  final ToggleTask toggleTask;

  TaskBloc({required this.getTasks, required this.addTask, required this.deleteTask, required this.toggleTask}) : super(TaskInitial()) {
    on<LoadTasks>((event, emit) async {
      emit(TaskLoading());
      final tasks = await getTasks();
      emit(TaskLoaded(tasks));
    });

    on<AddTaskEvent>((event, emit) async {
      await addTask(Task(id: const Uuid().v4(), title: event.title, isCompleted: false));
      add(LoadTasks());
    });

    on<DeleteTaskEvent>((event, emit) async {
      await deleteTask(event.id);
      add(LoadTasks());
    });

    on<ToggleTaskEvent>((event, emit) async {
      await toggleTask(event.id);
      add(LoadTasks());
    });
  }
}