import 'package:flutter/material.dart';
import 'package:todoapp/models/todo_model.dart';

class TodoItem extends StatelessWidget {
  final Todo todo;
  final VoidCallback onDelete;
  final VoidCallback onCheck;
  const TodoItem({
    super.key,
    required this.todo,
    required this.onDelete,
    required this.onCheck
    });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: Text(
        todo.todo,
        style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)
      ),
      leading: Checkbox(value: todo.isDone, onChanged: (_) => onCheck()),
      trailing: IconButton(onPressed: onDelete, icon: Icon(Icons.delete)),
    );
  }
}