import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../domain/entities/project.dart';
import '../providers/time_tracker_provider.dart';

class AddProjectDialog extends StatefulWidget {
  final Function(Project) onAdd;
  const AddProjectDialog({super.key, required this.onAdd});

  @override
  State<AddProjectDialog> createState() => _AddProjectDialogState();
}

class _AddProjectDialogState extends State<AddProjectDialog> {
  final TextEditingController _nameController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text('Add Project'),
      content: TextField(
        controller: _nameController,
        decoration: InputDecoration(labelText: 'Project Name'),
      ),
      actions: <Widget>[
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text('Cancel', style: TextStyle(color: Colors.cyan.shade800)),
        ),
        ElevatedButton(
          onPressed: () {
            var newProject = Project(
              id: DateTime.now().toString(),
              name: _nameController.text,
            );
            widget.onAdd(newProject);
            Provider.of<TimeTrackerProvider>(
              context,
              listen: false,
            ).addProject(newProject);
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
