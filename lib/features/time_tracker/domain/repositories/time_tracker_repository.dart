import '../entities/time_entry.dart';

abstract class TimeTrackerRepository {
  Future<List<TimeEntry>> getAllTimeTrackers();

  Future<void> addTimeTracker(TimeEntry timeEntry);

  Future<void> updateTimeTracker(TimeEntry timeEntry);

  Future<void> deleteTimeTracker(String id);
}