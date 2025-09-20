import '../repositories/time_tracker_repository.dart';

class DeleteTimeTracker {
  final TimeTrackerRepository repository;
  DeleteTimeTracker(this.repository);
  Future<void> call(String id) => repository.deleteTimeTracker(id);
}
