import 'package:day4/widgets/form.dart';
import 'package:flutter/material.dart';

class TodoScreen extends StatefulWidget {
  const TodoScreen({super.key});

  @override
  State<TodoScreen> createState() => _TodoScreenState();
}

class _TodoScreenState extends State<TodoScreen> {
  List<Todo> todoList = [];

  void createTodo(Todo newTodo) {
    todoList.add(newTodo);
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("todoList")),
      body: SizedBox(
        width: double.infinity,
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            children: [
              TodoForm(addTodo: createTodo),
              Expanded(
                child: ListView.builder(
                  itemCount: todoList.length,
                  itemBuilder: (context, index) => Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: ListTile(
                      title: Text(todoList[index].todo),
                      leading: IconButton(
                        onPressed: () {
                          todoList[index].isfinshed =
                              !todoList[index].isfinshed;
                          setState(() {});
                        },
                        icon: Icon(
                          todoList[index].isfinshed
                              ? Icons.check_circle
                              : Icons.close_rounded,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class Todo {
  String todo;
  bool isfinshed;

  Todo({required this.todo, this.isfinshed = false});
}
