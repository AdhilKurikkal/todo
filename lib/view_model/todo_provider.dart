import 'package:flutter/material.dart';
import 'package:todo_app/data/model/todo_model.dart';

class TodoProvider extends ChangeNotifier {
  List<TodoModel> _todos = [];

  List<TodoModel> get todos => _todos;

  //add todo
  void addTodo(String title) {
    _todos.add(TodoModel(text: title));
    notifyListeners();
  }

  //toggle todo

  void toggleTodo(int index) {
    _todos[index].isDone = !_todos[index].isDone;
    notifyListeners();
  }

  //remove

  void removeTodo(int index) {
    _todos.removeAt(index);
    notifyListeners();
  }

  //
  int get complete => _todos.where((todo) => todo.isDone).length;
}
