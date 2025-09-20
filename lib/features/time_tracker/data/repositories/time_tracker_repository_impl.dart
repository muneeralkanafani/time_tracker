import '../../domain/entities/time_entry.dart';
import '../../domain/repositories/time_tracker_repository.dart';
import '../datasources/time_tracker_local_datasource.dart';
import '../models/time_entry_model.dart';

class TimeTrackerRepositoryImpl implements TimeTrackerRepository {
  final TimeTrackerLocalDatasource localDataSource;
  TimeTrackerRepositoryImpl({required this.localDataSource});

  @override
  Future<void> addTimeTracker(TimeEntry timeEntry) async {
    final model = TimeEntryModel.fromEntity(timeEntry);
    await localDataSource.addTimeTracker(model);
  }

  @override
  Future<void> deleteTimeTracker(String id) =>
      localDataSource.deleteTimeTracker(id);

  @override
  Future<List<TimeEntry>> getAllTimeTrackers() async {
    final models = await localDataSource.getTimeTrackers();
    return models.map((m) => m.toEntity()).toList();
  }

  @override
  Future<void> updateTimeTracker(TimeEntry timeEntry) async {
    final model = TimeEntryModel.fromEntity(timeEntry);
    await localDataSource.updateTimeTracker(model);
  }
}
