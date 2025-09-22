import 'package:flutter_bloc/flutter_bloc.dart';

// Task Model
class Task {
  final String title;
  bool isDone;

  Task({required this.title, this.isDone = false});
}

class TodoCubit extends Cubit<List<Task>> {
  TodoCubit() : super([]);

  void addTask(String taskTitle) {
    final newTask = Task(title: taskTitle);
    emit([...state, newTask]);
  }

  void toggleTask(int index) {
    final updatedTasks = List<Task>.from(state);
    updatedTasks[index].isDone = !updatedTasks[index].isDone;
    emit(updatedTasks);
  }

  void removeTask(int index) {
    final updatedTasks = List<Task>.from(state);
    updatedTasks.removeAt(index);
    emit(updatedTasks);
  }
}
