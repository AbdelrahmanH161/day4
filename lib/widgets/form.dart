import 'package:day4/screens/todo_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:form_builder_validators/form_builder_validators.dart';

class TodoForm extends StatefulWidget {
  Function addTodo;
  TodoForm({super.key, required this.addTodo});

  @override
  State<TodoForm> createState() => _TodoFormState();
}

class _TodoFormState extends State<TodoForm> {
  final _formKey = GlobalKey<FormBuilderState>();
  @override
  Widget build(BuildContext context) {
    return FormBuilder(
      key: _formKey,
      child: Column(
        children: [
          FormBuilderTextField(
            name: 'todo',
            decoration: const InputDecoration(labelText: 'todo'),
            validator: FormBuilderValidators.compose([
              FormBuilderValidators.required(),
            ]),
          ),
          const SizedBox(height: 10),
          MaterialButton(
            color: Theme.of(context).colorScheme.secondary,
            onPressed: () {
              // Validate and save the form values
              _formKey.currentState?.saveAndValidate();
              debugPrint(_formKey.currentState?.value.toString());
              if (_formKey.currentState!.isValid) {
                Todo newtodo = Todo(todo: _formKey.currentState?.value['todo']);
                widget.addTodo(newtodo);
              }
            },
            child: const Text('add todo'),
          ),
        ],
      ),
    );
  }
}
