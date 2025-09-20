import '../../domain/entities/project.dart';

class ProjectModel extends Project {
  const ProjectModel({required super.id, required super.name});

  factory ProjectModel.fromJson(Map<String, dynamic> json) {
    return ProjectModel(id: json['id'], name: json['name']);
  }

  Map<String, dynamic> toJson() {
    return {'id': id, 'name': name};
  }
}
