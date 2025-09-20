import '../../domain/entities/time_entry.dart';

class TimeEntryModel extends TimeEntry {
  const TimeEntryModel({
    required super.id,
    required super.projectId,
    required super.taskId,
    required super.totalTime,
    required super.date,
    required super.notes,
  });

  factory TimeEntryModel.fromJson(Map<String, dynamic> json) {
    return TimeEntryModel(
      id: json['id'],
      projectId: json['projectId'],
      taskId: json['taskId'],
      totalTime: json['totalTime'],
      date: DateTime.parse(json['date']),
      notes: json['notes'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'projectId': projectId,
      'taskId': taskId,
      'totalTime': totalTime,
      'date': date.toIso8601String(),
      'notes': notes,
    };
  }

  TimeEntry toEntity() => TimeEntry(
    id: id,
    projectId: projectId,
    taskId: taskId,
    totalTime: totalTime,
    date: date,
    notes: notes,
  );

  static TimeEntryModel fromEntity(TimeEntry t) => TimeEntryModel(
    id: t.id,
    projectId: t.projectId,
    taskId: t.taskId,
    totalTime: t.totalTime,
    date: t.date,
    notes: t.notes,
  );
}
