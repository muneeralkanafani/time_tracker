import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../domain/entities/task.dart';
import '../providers/time_tracker_provider.dart';

class AddTaskDialog extends StatefulWidget {
  final Function(Task) onAdd;

  const AddTaskDialog({super.key, required this.onAdd});

  @override
  State<AddTaskDialog> createState() => _AddTaskDialogState();
}

class _AddTaskDialogState extends State<AddTaskDialog> {
  final TextEditingController _nameController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text('Add Task'),
      content: TextField(
        controller: _nameController,
        decoration: InputDecoration(labelText: 'Task Name'),
      ),
      actions: <Widget>[
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text('Cancel', style: TextStyle(color: Colors.cyan.shade800)),
        ),
        ElevatedButton(
          onPressed: () {
            var newTask = Task(
              id: DateTime.now().toString(),
              name: _nameController.text,
            );
            widget.onAdd(newTask);
            Provider.of<TimeTrackerProvider>(
              context,
              listen: false,
            ).addTask(newTask);
            _nameController.clear();
            Navigator.of(context).pop();
          },
          child: Text('Add', style: TextStyle(color: Colors.cyan.shade800)),
        ),
      ],
    );
  }

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }
}
