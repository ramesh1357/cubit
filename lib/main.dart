import 'package:cubit2/widgets/todopage.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'cubit/todo_cubit.dart';

void main() {
  runApp(TodoApp());
}

class TodoApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Cubit To-Do App',
      home: BlocProvider(
        create: (_) => TodoCubit(),
        child: TodoPage(),
      ),
    );
  }
}
