import 'package:flutter/material.dart';

class TaskTextField extends StatefulWidget {
  const TaskTextField({
    super.key,
    required this.controller,
    required this.updateIndex,
    required this.addTask,
    required this.updateTask,
  });

  final TextEditingController controller;
  final int updateIndex;

  final Function(String) addTask; // Callback for adding task
  final Function(String, int) updateTask; // Callback for updating task

  @override
  _TaskTextFieldState createState() => _TaskTextFieldState();
}

class _TaskTextFieldState extends State<TaskTextField> {
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          flex: 70,
          child: SizedBox(
            height: 60,
            child: TextFormField(
              controller: widget.controller,
              decoration: InputDecoration(
                labelText: 'Create Task...',
                labelStyle: TextStyle(
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                ),
                filled: true,
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: BorderSide(color: Colors.green),
                ),
              ),
            ),
          ),
        ),
        SizedBox(width: 5),
        SizedBox(
          height: 60, // Same height as TextFormField
          width: 60, // Make it square
          child: FloatingActionButton(
            onPressed: () {
              String taskText = widget.controller.text;
              if (taskText.isNotEmpty) {
                if (widget.updateIndex != -1) {
                  // Update existing task
                  widget.updateTask(taskText, widget.updateIndex);
                } else {
                  // Add new task
                  widget.addTask(taskText);
                }
              }
            },
            backgroundColor: Colors.green,
            foregroundColor: Colors.white,
            child: Icon(widget.updateIndex != -1 ? Icons.edit : Icons.add),
          ),
        ),
      ],
    );
  }
}
