import 'package:flutter/material.dart';
import '../models/todo.dart';

enum Filter { all, active, done }

class TodoProvider extends ChangeNotifier {
  final List<Todo> _todos = [];
  int _idCounter = 0;

  Filter _filter = Filter.all;

  List<Todo> get todos {
    switch (_filter) {
      case Filter.active:
        return _todos.where((t) => !t.isDone).toList();
      case Filter.done:
        return _todos.where((t) => t.isDone).toList();
      default:
        return _todos;
    }
  }

  Filter get filter => _filter;

  void setFilter(Filter value) {
    _filter = value;
    notifyListeners();
  }

  void addTodo(String title) {
    if (title.trim().isEmpty) return;

    _todos.add(Todo(id: _idCounter++, title: title.trim()));
    notifyListeners();
  }

  void toggleDone(int id) {
    final index = _todos.indexWhere((t) => t.id == id);
    if (index != -1) {
      _todos[index].isDone = !_todos[index].isDone;
      notifyListeners();
    }
  }

  void removeTodo(int id) {
    _todos.removeWhere((t) => t.id == id);
    notifyListeners();
  }
}
