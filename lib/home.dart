import 'package:flutter/material.dart';
import 'package:flutter_forms_files/models/todo.dart';
import 'package:flutter_forms_files/todo_list.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {

  final _formKey = GlobalKey<FormState>();
  Priority _selectedPriority = Priority.low;
  String _title = "";
  String _description ="";

  final List<Todo> todos = [
    const Todo(
        title: 'Buy milk',
        description: 'There is no milk left in the fridge!',
        priority: Priority.high),
    const Todo(
        title: 'Make the bed',
        description: 'Keep things tidy please..',
        priority: Priority.low),
    const Todo(
        title: 'Pay bills',
        description: 'The gas bill needs paying ASAP.',
        priority: Priority.urgent),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Todo List'),
        centerTitle: true,
        backgroundColor: Colors.grey[200],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Expanded(child: TodoList(todos: todos)),
            // form stuff below here

            Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  //Todo Title
                  TextFormField(
                    maxLength: 20,
                    decoration: InputDecoration(
                      label: Text("Todo Title"),
                    ),
                    validator: (value){
                      if(value == null || value.isEmpty){
                        return "Please enter a title";
                      }
                      return null;
                    },
                    onSaved: (value){
                      _title = value!;
                    },

                  ),

                  //Todo Description
                  TextFormField(
                    maxLength: 40,
                    decoration: InputDecoration(
                      label: Text("Todo Description"),
                    ),
                    validator: (value){
                      if(value == null || value.isEmpty || value.length < 5){
                        return "Please enter a description at least 5 characters long";
                      }
                      return null;
                    },
                      onSaved: (value){
                        _description = value!;
                      },
                  ),

                  //Todo Priority

                  DropdownButtonFormField(
                    value: _selectedPriority,
                      decoration: InputDecoration(
                        label: Text("Priority of the Todo"),
                      ),
                      items: Priority.values.map((p){
                    return DropdownMenuItem(
                      value: p,
                      child: Text(p.title),
                    );
                  }).toList(),
                      onChanged: (v){
                      setState(() {
                        _selectedPriority = v!;
                      });
                      }),

                  //submit button
                  FilledButton(
                      onPressed: () {
                        if(_formKey.currentState!.validate()){
                          _formKey.currentState!.save();

                          setState(() {
                            todos.add(Todo(title: _title, description: _description, priority: _selectedPriority));
                          });

                          _formKey.currentState!.reset();
                          _selectedPriority = Priority.low;
                        }
                      },
                      style: FilledButton.styleFrom(
                      backgroundColor: Colors.grey[800],
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8)
                        )
                    ),
                    child: Text('Submit'),
                  )
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
