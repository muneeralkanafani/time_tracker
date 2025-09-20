import '../entities/time_entry.dart';
import '../repositories/time_tracker_repository.dart';

class UpdateTimeTracker {
  final TimeTrackerRepository repository;
  UpdateTimeTracker(this.repository);
  Future<void> call(TimeEntry timeEntry) =>
      repository.updateTimeTracker(timeEntry);
}
