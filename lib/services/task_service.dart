import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:taskflow/model/task_model.dart';

class TaskService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;

  CollectionReference<Map<String, dynamic>>? _userTasksCollection() {
    final uid = _auth.currentUser?.uid;
    if (uid == null) return null;
    return _firestore.collection('users').doc(uid).collection('tasks');
  }

  /// Adds a new task under `users/{uid}/tasks`
  Future<void> addTask(Task task) async {
    final collection = _userTasksCollection();
    if (collection == null) {
      throw Exception('User must be logged in to create a task.');
    }
    await collection.add(task.toMap());
  }

  /// Streams all tasks for the currently logged-in user in real time
  Stream<List<Task>> streamTasks() {
    final collection = _userTasksCollection();
    if (collection == null) {
      return Stream.value([]);
    }
    return collection
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map((snapshot) {
      return snapshot.docs
          .map((doc) => Task.fromMap(doc.id, doc.data()))
          .toList();
    });
  }

  /// Toggles a task's completion status
  Future<void> toggleTaskComplete(String taskId, bool isComplete) async {
    final collection = _userTasksCollection();
    if (collection == null) return;
    await collection.doc(taskId).update({'isComplete': isComplete});
  }

  /// Deletes a task by ID
  Future<void> deleteTask(String taskId) async {
    final collection = _userTasksCollection();
    if (collection == null) return;
    await collection.doc(taskId).delete();
  }
}
