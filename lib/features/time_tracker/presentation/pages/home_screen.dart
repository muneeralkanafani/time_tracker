import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import '../../domain/entities/time_entry.dart';
import 'time_entry_screen.dart';
import '../providers/time_tracker_provider.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Time Tracking"),
        backgroundColor: Colors.cyan[800],
        foregroundColor: Colors.white,
        bottom: TabBar(
          controller: _tabController,
          indicatorColor: Colors.white,
          labelColor: Colors.white,
          unselectedLabelColor: Colors.white70,
          tabs: [Tab(text: "All Entries"), Tab(text: "Grouped by Projects")],
        ),
      ),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: <Widget>[
            DrawerHeader(
              decoration: BoxDecoration(color: Colors.cyan.shade800),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'Menu',
                    style: TextStyle(color: Colors.white, fontSize: 24),
                  ),
                  SizedBox(height: 5),
                  Text(
                    "you can edit the Projects and the Tasks from here:",
                    style: TextStyle(color: Colors.white, fontSize: 15),
                  ),
                ],
              ),
            ),
            ListTile(
              leading: Icon(Icons.folder, color: Colors.cyan.shade800),
              title: Text('Projects'),
              onTap: () {
                Navigator.pop(context);
                Navigator.pushNamed(context, '/manage_projects');
              },
            ),
            ListTile(
              leading: Icon(Icons.assignment, color: Colors.cyan.shade800),
              title: Text('Manage Tags'),
              onTap: () {
                Navigator.pop(context);
                Navigator.pushNamed(context, '/manage_tasks');
              },
            ),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [buildAllEntries(context), buildGroupByProjects(context)],
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.cyan[800],
        onPressed:
            () => Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => AddTimeEntryScreen()),
            ),
        tooltip: 'Add Time Entry',
        child: Icon(Icons.add, color: Colors.white),
      ),
    );
  }

  Widget buildAllEntries(BuildContext context) {
    return Consumer<TimeTrackerProvider>(
      builder: (context, provider, child) {
        if (provider.timeEntries.isEmpty) {
          return Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.hourglass_empty, size: 200, color: Colors.grey),
              Text(
                "No time entries yet!",
                style: TextStyle(
                  color: Colors.grey[600],
                  fontSize: 25,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                "Click the + button to add your first entry.",
                style: TextStyle(color: Colors.grey[600], fontSize: 18),
              ),
              SizedBox(height: 30),
            ],
          );
        }
        return ListView.builder(
          itemCount: provider.timeEntries.length,
          itemBuilder: (context, index) {
            final timeEntry = provider.timeEntries[index];
            String formattedDate = DateFormat(
              'MMM dd, yyyy',
            ).format(provider.timeEntries[index].date);
            return Padding(
              padding: const EdgeInsets.all(8.0),
              child: Stack(
                children: [
                  Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(15),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black12,
                          blurRadius: 5,
                          offset: Offset(2, 2),
                        ),
                        BoxShadow(
                          color: Colors.black12,
                          blurRadius: 5,
                          offset: Offset(-2, -2),
                        ),
                      ],
                    ),
                    child: ListTile(
                      title: Text(
                        "${getProjectNameById(context, timeEntry.projectId)} - ${getTaskNameById(context, timeEntry.taskId)}",
                        style: TextStyle(
                          color: Colors.cyan.shade800,
                          fontWeight: FontWeight.bold,
                          fontSize: 17,
                        ),
                      ),
                      subtitle: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text("Total Time: ${timeEntry.totalTime} hours"),
                          Text("Date: $formattedDate"),
                          Text("Note: ${timeEntry.notes}"),
                        ],
                      ),
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder:
                                (context) => AddTimeEntryScreen(
                                  initialTimeEntry: timeEntry,
                                ),
                          ),
                        );
                      },
                    ),
                  ),
                  Positioned(
                    right: 15,
                    top: 25,
                    child: IconButton(
                      onPressed: () => provider.remove(timeEntry.id),
                      icon: Icon(Icons.delete, color: Colors.red, size: 30),
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }

  Widget buildGroupByProjects(BuildContext context) {
    return Consumer<TimeTrackerProvider>(
      builder: (context, provider, child) {
        if (provider.timeEntries.isEmpty) {
          return Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.hourglass_empty, size: 200, color: Colors.grey),
              Text(
                "No time entries yet!",
                style: TextStyle(
                  color: Colors.grey[600],
                  fontSize: 25,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                "Click the + button to add your first entry.",
                style: TextStyle(color: Colors.grey[600], fontSize: 18),
              ),
              SizedBox(height: 30),
            ],
          );
        }
        var grouped = groupBy(
          provider.timeEntries,
          (TimeEntry e) => e.projectId,
        );
        return ListView(
          children:
              grouped.entries.map((entry) {
                String projectName = getProjectNameById(context, entry.key);
                return Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(15),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black12,
                          blurRadius: 5,
                          offset: Offset(2, 2),
                        ),
                        BoxShadow(
                          color: Colors.black12,
                          blurRadius: 5,
                          offset: Offset(-2, -2),
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Padding(
                          padding: EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 8,
                          ),
                          child: Text(
                            projectName,
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: Colors.cyan.shade800,
                            ),
                          ),
                        ),
                        ListView.builder(
                          padding: EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 7,
                          ),
                          physics: NeverScrollableScrollPhysics(),
                          shrinkWrap: true,
                          itemCount: entry.value.length,
                          itemBuilder: (context, index) {
                            TimeEntry timeEntry = entry.value[index];
                            return Text(
                              "- ${getTaskNameById(context, timeEntry.taskId)}: ${timeEntry.totalTime} hours (${DateFormat('MMM dd, yyyy').format(provider.timeEntries[index].date)})",
                            );
                          },
                        ),
                      ],
                    ),
                  ),
                );
              }).toList(),
        );
      },
    );
  }

  String getProjectNameById(BuildContext context, String projectId) {
    var project = Provider.of<TimeTrackerProvider>(
      context,
      listen: false,
    ).projects.firstWhere((pro) => pro.id == projectId);
    return project.name;
  }

  String getTaskNameById(BuildContext context, String taskId) {
    var task = Provider.of<TimeTrackerProvider>(
      context,
      listen: false,
    ).tasks.firstWhere((task) => task.id == taskId);
    return task.name;
  }
}
