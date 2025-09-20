import 'package:equatable/equatable.dart';

class Task extends Equatable {
  final String id;
  final String name;
  const Task({required this.id, required this.name});
  @override
  List<Object?> get props => [id, name];
}