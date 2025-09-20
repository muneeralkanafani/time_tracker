import '../entities/time_entry.dart';
import '../repositories/time_tracker_repository.dart';

class GetTimeTrackers {
  final TimeTrackerRepository repository;

  GetTimeTrackers(this.repository);

  Future<List<TimeEntry>> call() => repository.getAllTimeTrackers();
}
