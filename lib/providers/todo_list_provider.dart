import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod_todo/models/todo.dart';
import 'package:flutter_riverpod_todo/models/todo_filter_type.dart';
import 'package:flutter_riverpod_todo/providers/todo_filter_provider.dart';
import 'package:flutter_riverpod_todo/providers/todo_repository_provider.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'todo_list_provider.g.dart';

@riverpod
class TodoList extends _$TodoList {
  @override
  Future<List<Todo>> build() async {
    final todoRepository = ref.watch(todoRepositoryProvider);

    return await todoRepository.loadTodos();
  }

  Future<void> addTodo(String title) async {
    final todoRepository = ref.watch(todoRepositoryProvider);
    await todoRepository.addTodo(title);

    ref.invalidateSelf();

    await future;
  }

  Future<void> toggleTodo(String id) async {
    final todoRepository = ref.watch(todoRepositoryProvider);
    await todoRepository.toggleTodo(id);

    ref.invalidateSelf();

    await future;
  }

  Future<void> updateTodo(Todo todo) async {
    final todoRepository = ref.watch(todoRepositoryProvider);
    await todoRepository.updateTodo(todo);

    ref.invalidateSelf();

    await future;
  }

  Future<void> removeTodo(String id) async {
    final todoRepository = ref.watch(todoRepositoryProvider);
    await todoRepository.removeTodo(id);

    ref.invalidateSelf();

    await future;
  }
}

@riverpod
List<Todo> filteredTodos(Ref ref) {
  final filter = ref.watch(todoFilterProvider);
  final todoList = ref.watch(todoListProvider);

  return todoList.when(
    data: (todos) {
      switch (filter) {
        case TodoFilterType.all:
          return todos;
        case TodoFilterType.active:
          return todos.where((todo) => !todo.isDone).toList();
        case TodoFilterType.completed:
          return todos.where((todo) => todo.isDone).toList();
      }
    },
    loading: () => todoList.valueOrNull ?? [],
    error: (error, stackTrace) {
      debugPrint("Error: $error");
      return [];
    },
  );
}

@riverpod
int uncompletedTodoCount(Ref ref) {
  try {
    final todoList = ref.watch(todoListProvider).requireValue;
    return todoList.where((todo) => !todo.isDone).length;
  } catch (e) {
    return 0;
  }
}
