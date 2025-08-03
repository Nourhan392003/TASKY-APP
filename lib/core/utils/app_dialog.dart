import 'package:flutter/material.dart';

abstract class AppDialog {
  static showDialogLoading(BuildContext context) {
    showDialog() {
      context:
      context;
      builder:
      (context) => AlertDialog(
        content: Row(
          children: [
            CircularProgressIndicator(),
            SizedBox(height: 15),
            Text(
              'Loading...',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),
          ],
        ),
      );
    }
  }

  static void showDialogError(BuildContext context, String error) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(
          'error',
          style: TextStyle(
            fontSize:13,
            color: Colors.red,
          ),
        ),
        content: Text(error,
          style: TextStyle(
            fontSize:15,
            color: Colors.red,
            fontWeight: FontWeight.bold 
          ),
        ),
        
      ),
    );
  }
}
