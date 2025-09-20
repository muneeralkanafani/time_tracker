import 'package:flutter/material.dart';

import '../../domain/entities/project.dart';
import '../../domain/entities/task.dart';
import '../../domain/entities/time_entry.dart';
import '../../domain/usecases/add_time_tracker.dart';
import '../../domain/usecases/delete_time_tracker.dart';
import '../../domain/usecases/get_time_trackers.dart';
import '../../domain/usecases/update_time_tracker.dart';

class TimeTrackerProvider with ChangeNotifier {
  final GetTimeTrackers getTimeTrackersUC;
  final AddTimeTracker addTimeTrackerUC;
  final UpdateTimeTracker updateTimeTrackerUC;
  final DeleteTimeTracker deleteTimeTrackerUC;

  List<TimeEntry> _timeEntries = [];

  final List<Project> _projects = [
    Project(id: '1', name: 'Project Alpha'),
    Project(id: '2', name: 'Project Bata'),
    Project(id: '3', name: 'Project Gamma'),
  ];
  final List<Task> _tasks = [
    Task(id: '1', name: 'Task A'),
    Task(id: '2', name: 'Task B'),
    Task(id: '3', name: 'Task C'),
  ];

  List<TimeEntry> get timeEntries => _timeEntries;
  List<Project> get projects => _projects;
  List<Task> get tasks => _tasks;

  TimeTrackerProvider({
    required this.getTimeTrackersUC,
    required this.addTimeTrackerUC,
    required this.updateTimeTrackerUC,
    required this.deleteTimeTrackerUC,
  }) {
    _load();
  }

  Future<void> _load() async {
    _timeEntries = await getTimeTrackersUC.call();
    notifyListeners();
  }

  Future<void> addOrUpdateExpense(TimeEntry timeEntry) async {
    final idx = _timeEntries.indexWhere((e) => e.id == timeEntry.id);
    if (idx == -1) {
      await addTimeTrackerUC.call(timeEntry);
      _timeEntries.add(timeEntry);
    } else {
      await updateTimeTrackerUC.call(timeEntry);
      _timeEntries[idx] = timeEntry;
    }
    notifyListeners();
  }

  Future<void> remove(String id) async {
    await deleteTimeTrackerUC.call(id);
    _timeEntries.removeWhere((e) => e.id == id);
    notifyListeners();
  }

  void addProject(Project project) {
    if (!_projects.any((cat) => cat.name == project.name)) {
      _projects.add(project);
      notifyListeners();
    }
  }

  void deleteProject(String id) {
    _projects.removeWhere((project) => project.id == id);
    notifyListeners();
  }

  void addTask(Task task) {
    if (!_tasks.any((t) => t.name == task.name)) {
      _tasks.add(task);
      notifyListeners();
    }
  }

  void deleteTask(String id) {
    _tasks.removeWhere((task) => task.id == id);
    notifyListeners();
  }
}
