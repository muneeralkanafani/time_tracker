import 'package:equatable/equatable.dart';

class TimeEntry extends Equatable {
  final String id;
  final String projectId;
  final String taskId;
  final double totalTime;
  final DateTime date;
  final String notes;
  const TimeEntry({
    required this.id,
    required this.projectId,
    required this.taskId,
    required this.totalTime,
    required this.date,
    required this.notes,
  });
  @override
  List<Object?> get props => [id, projectId, taskId, totalTime, date, notes];
}
