import 'package:flutter/material.dart';
import 'package:tasky_app/core/constant/app_assets.dart';
import 'package:tasky_app/core/utils/app_dialog.dart';
import 'package:tasky_app/data/firebase/firebase_database.dart';
import 'package:tasky_app/data/model/task_model.dart';
import 'package:tasky_app/screens/Home/widget/home_screen.dart';

class DetailsTaskScreen extends StatelessWidget {
  const DetailsTaskScreen({super.key, required this.taskModel});
  static String routeName = 'DetailsTaskScreen';
  final TaskModel taskModel;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF7F6FB),
      appBar: AppBar(
        leading: InkWell(
          onTap: () {
            Navigator.pop(context);
          },
          child: Container(
            margin: EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: const Color.fromARGB(255, 233, 229, 229),
              borderRadius: BorderRadius.circular(4),
            ),
            child: Icon(Icons.cancel_presentation, color: Colors.red),
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Transform.scale(
                  scale: 1,
                  child: Radio(value: true, groupValue: '', onChanged: (_) {}),
                ),

                const SizedBox(width: 8),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        taskModel.title,
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w400,
                          color: Color(0xff24252C),
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        taskModel.description,
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w400,
                          color: Color(0xff6E6A7C),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 48),
                IconButton(
                  onPressed: () {
                    AppDialog.showDialogLoading(context);
                    FirebaseDatabase.updateTask(
                      TaskModel(
                        taskModel.id,
                        title: 'Task app',
                        description: taskModel.description,
                        date: taskModel.date,
                        priority: 1,
                      
                       
                      ),
                    ).then((_) {
                      Navigator.of(context).pop();
                      Navigator.of(context).pushReplacementNamed(
                          HomeScreen.routeName);
                    }).catchError((error) {
                      Navigator.of(context).pop();
                      AppDialog.showDialogError(context, error.toString());
                    });
                  },
                  icon: const Icon(Icons.edit, color: Color(0xff5F33E1)),
                ),
              ],
            ),
            const SizedBox(height: 34),

            Row(
              spacing: 11,
              children: [
                const Icon(Icons.alarm, size: 24, color: Color(0xff5F33E1)),
                const SizedBox(width: 8),
                const Text(
                  "Task Time:",
                  style: TextStyle(
                    fontSize: 16,
                    color: Color(0xff24252C),
                    fontWeight: FontWeight.w400,
                  ),
                ),
                const Spacer(),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xff6E6A7C),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    "${taskModel.date.day}/${taskModel.date.month}/${taskModel.date.year}",
                    style: const TextStyle(color: Colors.white, fontSize: 14),
                  ),
                ),
              ],
            ),
            SizedBox(height: 95),

            Row(
              spacing: 11,
              children: [
                const Icon(Icons.flag, size: 24, color: Color(0xff5F33E1)),
                const SizedBox(width: 8),
                const Text(
                  "Task Priority:",
                  style: TextStyle(
                    fontSize: 16,
                    color: Color(0xff24252C),
                    fontWeight: FontWeight.w400,
                  ),
                ),
                const Spacer(),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xff6E6A7C),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    _priorityText(taskModel.priority),
                    style: const TextStyle(color: Colors.white, fontSize: 14),
                  ),
                ),
              ],
            ),

            SizedBox(height: 95),
            Row(
              spacing: 11,
              children: [
                IconButton(
                  onPressed: () {
                    AppDialog.showDialogLoading(context);
                    FirebaseDatabase.deleteTask(taskModel)
                        .then((_) {
                          Navigator.pop(context);
                          Navigator.of(
                            context,
                          ).pushReplacementNamed(HomeScreen.routeName);
                        })
                        .catchError((error) {
                          Navigator.pop(context);
                          AppDialog.showDialogError(context, error.toString());
                        });
                  },
                  icon: Icon(Icons.delete, color: Colors.red),
                ),

                Text(
                  'Delete Task',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w400,
                    color: Colors.red,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  String _priorityText(int level) {
    switch (level) {
      case 1:
        return "Low";
      case 2:
        return "Medium";
      case 3:
        return "High";
      default:
        return "Default";
    }
  }
}
