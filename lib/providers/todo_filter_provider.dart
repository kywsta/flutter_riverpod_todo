import 'package:flutter_riverpod_todo/models/todo_filter_type.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'todo_filter_provider.g.dart';

@riverpod
class TodoFilter extends _$TodoFilter {
  @override
  TodoFilterType build() => TodoFilterType.all;

  void setFilter(TodoFilterType filter) {
    state = filter;
  }
}