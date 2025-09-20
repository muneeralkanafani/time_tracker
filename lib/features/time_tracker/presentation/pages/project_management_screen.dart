import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/time_tracker_provider.dart';
import '../widgets/add_project_dialog.dart';

class ProjectManagementScreen extends StatelessWidget {
  const ProjectManagementScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Manage Projects"),
        backgroundColor: Colors.cyan.shade800,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            onPressed: () {
              showDialog(
                context: context,
                builder:
                    (context) => AddProjectDialog(
                      onAdd: (newProject) {
                        Provider.of<TimeTrackerProvider>(
                          context,
                          listen: false,
                        ).addProject(newProject);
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
            itemCount: provider.projects.length,
            itemBuilder: (context, index) {
              final project = provider.projects[index];
              return Card(
                color: Colors.cyan[50],
                margin: EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                child: ListTile(
                  title: Text(project.name),
                  trailing: IconButton(
                    icon: Icon(Icons.delete, color: Colors.red),
                    onPressed: () {
                      provider.deleteProject(project.id);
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
