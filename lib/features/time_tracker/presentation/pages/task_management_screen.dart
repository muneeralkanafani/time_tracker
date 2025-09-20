import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/time_tracker_provider.dart';
import '../widgets/add_task_dialog.dart';

class TaskManagementScreen extends StatelessWidget {
  const TaskManagementScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Manage Tasks"),
        backgroundColor: Colors.cyan.shade800,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            onPressed: () {
              showDialog(
                context: context,
                builder:
                    (context) => AddTaskDialog(
                      onAdd: (newTask) {
                        Provider.of<TimeTrackerProvider>(
                          context,
                          listen: false,
                        ).addTask(newTask);
                        Navigator.pop(context);
                      },
                    ),
              );
            },
            icon: Icon(Icons.add),
          ),
        ],
      ),
      body: Consumer<TimeTrackerProvider>(
        builder: (context, provider, child) {
          return ListView.builder(
            padding: const EdgeInsets.symmetric(vertical: 10),
            itemCount: provider.tasks.length,
            itemBuilder: (context, index) {
              final task = provider.tasks[index];
              return Card(
                color: Colors.cyan[50],
                margin: EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                child: ListTile(
                  title: Text(task.name),
                  trailing: IconButton(
                    icon: Icon(Icons.delete, color: Colors.red),
                    onPressed: () {
                      provider.deleteTask(task.id);
                    },
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
