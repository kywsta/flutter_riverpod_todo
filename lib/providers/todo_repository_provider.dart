import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod_todo/repositories/in_memory_todo_repository.dart';
import 'package:flutter_riverpod_todo/repositories/todo_repository.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'todo_repository_provider.g.dart';

@riverpod
TodoRepository todoRepository(Ref ref) {
  return InMemoryTodoRepository();
}
