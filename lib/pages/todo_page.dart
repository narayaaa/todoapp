import 'package:flutter/material.dart';
import 'package:todoapp/models/todo_model.dart';
import 'package:todoapp/widgets/todo_item.dart';

class TodoPage extends StatefulWidget {
  const TodoPage({super.key});

  @override
  State<TodoPage> createState() => _TodoPageState();
}

class _TodoPageState extends State<TodoPage> {
  final List<Todo> todos = [];

  void addTodo(String todo){
    setState(() {
      todos.add(Todo(todo: todo, isDone: false));
    });
  }

  void removeTodo(){
    setState(() {
      todos.removeLast();
    });
  }

  void checkTodo(int index){
    setState(() {
      todos[index].isDone = !todos[index].isDone;
    });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('To Do List')),

      body: ListView.builder(
        itemCount: todos.length,
        itemBuilder: (context, index){
        final todo = todos[index];
        return TodoItem(
          todo: todo,
          onCheck: () => checkTodo(index),
          onDelete: () => removeTodo(),
        );
      }),
        floatingActionButton: FloatingActionButton(
        child: Icon(Icons.add),
      onPressed: () => inputTodo(context),
    ),
      );
      
  }
  void inputTodo(BuildContext context){
 final controller = TextEditingController();
 showDialog(context: context,
 builder:(BuildContext context) => Dialog(
  child: Padding(padding: const EdgeInsets.all(10),
  child: Column(
    mainAxisSize: MainAxisSize.min,
    children: [
      TextFormField(
        controller: controller,
        decoration: InputDecoration( hintText: 'Input Todo')),
        SizedBox(height:10),
       ElevatedButton(
        onPressed: () {
        addTodo(controller.text);
        Navigator.pop(context);
        },
        child: Text('Done')),
    ],
  ),
 ),
 ),
 );
}
}

