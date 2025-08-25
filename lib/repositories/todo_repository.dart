import 'package:flutter_riverpod_todo/models/todo.dart';

abstract class TodoRepository {
  Future<List<Todo>> loadTodos();
  Future<void> addTodo(String title);
  Future<void> toggleTodo(String id);
  Future<void> updateTodo(Todo todo);
  Future<void> removeTodo(String id);
}