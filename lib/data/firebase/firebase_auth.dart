import 'dart:developer';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:tasky_app/core/utils/app_shared_prefrance.dart';
import 'package:tasky_app/data/firebase/firebase_database.dart';
import 'package:tasky_app/data/model/user_model.dart';

abstract class FirebaseAuthUser {
  static Future<void> login(String email, String password) async {
    try {
     final user = await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: email,
        password: password,
        
      );
    
       await AppSharedPrefrance.savedData('uid', user.user?.uid ?? '');
 
    } on FirebaseAuthException catch (e) {
      if (e.code == 'user-not-found') {
        log('No user found for that email.');
        throw  'No user found for that email.';
      } else if (e.code == 'wrong-password') {
        log('Wrong password provided for that user.');
        throw  'Wrong password provided.';
      } else {
        log(e.message ?? 'Unknown FirebaseAuth error');
        throw e.message ?? 'Unknown FirebaseAuth error';
      }
    } catch (e) {
      throw 'Login failed: $e';
    }
  }


  static Future<void> register(
{  required String userName,
  required String email,
  required String password
  }
     ) async {
    try {
    final user=  await FirebaseAuth.instance.createUserWithEmailAndPassword(
        email: email,
        password: password,

      );    
      await FirebaseDatabase.createUser(UserModel(
         email: email,
         password: password,
         name: userName,
         id: user.user?.uid ?? '',
       ));
    } on FirebaseAuthException catch (e) {
      if (e.code == 'weak-password') {
        log('The password provided is too weak.');
        throw'The password provided is too weak.';
      } else if (e.code == 'email-already-in-use') {

        log('The account already exists for that email.');
        throw 'The account already exists for that email.';
      } else {
        log(e.message ?? 'Registration failed');
    
        throw e.message ?? 'Registration failed';
      }
    } catch (e) {
   
      throw 'Something went wrong during registration$e';
    }
  }
}
