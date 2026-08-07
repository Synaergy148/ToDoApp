import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/task_model.dart';

class FirestoreService {

  final FirebaseFirestore _db = FirebaseFirestore.instance;


  Future<void> addTask(Task task, String userId) async {

    await _db
        .collection("users")
        .doc(userId)
        .collection("tasks")
        .add({

      "title": task.title,
      "description": task.description,
      "category": task.category,
      "priority": task.priority,
      "completed": task.completed,
      "dueDate": task.dueDate,

    });

  }


}