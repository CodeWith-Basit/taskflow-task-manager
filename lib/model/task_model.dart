import 'package:cloud_firestore/cloud_firestore.dart';

class Task {
  final String id;
  final String taskName;
  final String taskDescp;
  final bool isComplete;
  final String priority;
  final String category;
  final DateTime? dueDate;
  final String? dueTime;
  final DateTime? createdAt;

  const Task({
    this.id = '',
    required this.taskName,
    required this.taskDescp,
    this.isComplete = false,
    required this.priority,
    this.category = 'Work',
    this.dueDate,
    this.dueTime,
    this.createdAt,
  });

  Map<String, dynamic> toMap() {
    return {
      'taskName': taskName,
      'taskDescp': taskDescp,
      'isComplete': isComplete,
      'priority': priority,
      'category': category,
      'dueDate': dueDate != null ? Timestamp.fromDate(dueDate!) : null,
      'dueTime': dueTime,
      'createdAt': createdAt != null
          ? Timestamp.fromDate(createdAt!)
          : FieldValue.serverTimestamp(),
    };
  }

  factory Task.fromMap(String id, Map<String, dynamic> map) {
    return Task(
      id: id,
      taskName: map['taskName'] ?? '',
      taskDescp: map['taskDescp'] ?? '',
      isComplete: map['isComplete'] ?? false,
      priority: map['priority'] ?? 'Medium',
      category: map['category'] ?? 'Work',
      dueDate: (map['dueDate'] as Timestamp?)?.toDate(),
      dueTime: map['dueTime'],
      createdAt: (map['createdAt'] as Timestamp?)?.toDate(),
    );
  }
}
