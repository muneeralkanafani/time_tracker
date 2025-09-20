import '../../domain/entities/task.dart';

class TaskModel extends Task {
  const TaskModel({required super.id, required super.name});

  factory TaskModel.fromJson(Map<String, dynamic> json) {
    return TaskModel(id: json['id'], name: json['name']);
  }

  Map<String, dynamic> toJson() {
    return {'id': id, 'name': name};
  }
}
