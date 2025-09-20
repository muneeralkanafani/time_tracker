import '../entities/time_entry.dart';
import '../repositories/time_tracker_repository.dart';

class AddTimeTracker {
  final TimeTrackerRepository repository;
  AddTimeTracker(this.repository);
  Future<void> call(TimeEntry timeEntry) =>
      repository.addTimeTracker(timeEntry);
}
