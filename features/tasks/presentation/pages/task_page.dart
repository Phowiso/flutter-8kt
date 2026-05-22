import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/task_bloc.dart';
import '../bloc/task_event.dart';
import '../bloc/task_state.dart';
class TaskPage extends StatelessWidget {
  const TaskPage({super.key});
  @override
  Widget build(BuildContext context) {
    final TextEditingController controller = TextEditingController();
    return Scaffold(
      appBar: AppBar(title: const Text('Task Manager')),
      body: BlocBuilder<TaskBloc, TaskState>(
        builder: (context, state) {
          if (state is TaskLoading) return const Center(child: CircularProgressIndicator());
          if (state is TaskLoaded) {
            return ListView.builder(
              itemCount: state.tasks.length,
              itemBuilder: (context, index) {
                final task = state.tasks[index];
                return ListTile(
                  title: Text(task.title, style: TextStyle(decoration: task.isCompleted ? TextDecoration.lineThrough : null)),
                  leading: Checkbox(value: task.isCompleted, onChanged: (_) => context.read<TaskBloc>().add(ToggleTaskEvent(task.id))),
                  trailing: IconButton(icon: const Icon(Icons.delete), onPressed: () => context.read<TaskBloc>().add(DeleteTaskEvent(task.id))),
                );
              },
            );
          }
          return const SizedBox();
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => showDialog(
          context: context,
          builder: (context) => AlertDialog(
            title: const Text('Add Task'),
            content: TextField(controller: controller),
            actions: [
              TextButton(onPressed: () { Navigator.pop(context); }, child: const Text('Cancel')),
              TextButton(onPressed: () { context.read<TaskBloc>().add(AddTaskEvent(controller.text)); Navigator.pop(context); }, child: const Text('Add'))
            ],
          ),
        ),
        child: const Icon(Icons.add),
      ),
    );
  }
}