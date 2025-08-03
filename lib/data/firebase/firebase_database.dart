import 'package:firebase_auth/firebase_auth.dart';
import 'package:tasky_app/data/model/user_model.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

import '../model/task_model.dart';

abstract class FirebaseDatabase {
  static CollectionReference<UserModel> collectionUser() {
    return FirebaseFirestore.instance
        .collection('users')
        .withConverter(
          fromFirestore: (snapshot, _) => UserModel.fromJson(snapshot.data()!),
          toFirestore: (user, _) => user.toJson(),
        );
  }

  //createUser
  static Future<void> createUser(UserModel user) async {
    return collectionUser().doc(user.id).set(user);
  }

  //getUser
  static Future<UserModel?> getUser(String userId) async {
    var data = await collectionUser().doc(userId).get();
    return data.data();
  }
  //collectionTask

 static CollectionReference<TaskModel> collectionTask() {
  final currentUser = FirebaseAuth.instance.currentUser;

  if (currentUser == null) {
    throw Exception('❌ User is not logged in. Cannot access Firestore tasks.');
  }

  String userId = currentUser.uid;

  return collectionUser()
      .doc(userId)
      .collection('tasks')
      .withConverter<TaskModel>(
        fromFirestore: (snapshot, _) => TaskModel.fromJson(snapshot.data()!),
        toFirestore: (task, _) => task.toJson(),
      );
}


  //addTask
  static Future<void> addTask({

    required String title,
    required String description,
    required String date,
    required String priority,
  }) async {
  var docRef = collectionTask().doc();
  var userId = docRef.id;
  TaskModel userTask = TaskModel(
   userId,
    title: title,
    description: description,
    date: DateTime.parse(date),
    priority: int.parse(priority), 
  );

    return docRef.set(userTask);
  }

  //getTasks
  static Future<List<TaskModel>> getAllTasks() async {
    var dataListOfTask = await collectionTask().get();
    return dataListOfTask.docs.map((task) => task.data()).toList();
  }

  //updateTask
  static Future<void> updateTask(TaskModel task) async {
    return collectionTask().doc(task.id).update(task.toJson());
  }

  //deleteTask
  static Future<void> deleteTask(TaskModel taskId) async {
    return collectionTask().doc(taskId.id).delete();
  }
}
