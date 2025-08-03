
import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:tasky_app/core/constant/app_assets.dart';
import 'package:tasky_app/core/utils/app_dialog.dart';
import 'package:tasky_app/data/firebase/firebase_database.dart';
import 'package:tasky_app/data/model/task_model.dart';
import 'package:tasky_app/screens/Home/widget/alert_dialog_widget.dart';
import 'package:tasky_app/screens/Home/widget/container_priotry_widget.dart';
import 'package:tasky_app/screens/Home/widget/details_task_screen.dart';
import 'package:tasky_app/screens/Home/widget/empty_screen.dart';
import 'package:tasky_app/screens/Home/widget/show_bottom_sheet_widget.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  static const String routeName = 'home_screen';

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  var titleTask = TextEditingController();
  var taskDescription = TextEditingController();
  int priority = 0;
  DateTime selectedDate = DateTime.now();
  List<TaskModel> taskList = [];
  @override
  void initState() {
    super.initState();
    getTask();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Image.asset(AssetsConstant.logoIcon),
                  Image.asset(AssetsConstant.logoutIcon),
                ],
              ),
              SizedBox(height: 43),

              Container(
                padding: EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                width: 76,
                height: 31,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(5),
                  border: Border.all(color: Color(0xff24252C)),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Expanded(
                      child: Text(
                        'Today',
                        style: TextStyle(color: Color(0xff24252C)),
                      ),
                    ),
                    Expanded(
                      child: Icon(
                        Icons.arrow_drop_down,
                        color: Color(0xff24252C),
                        size: 20,
                      ),
                    ),
                  ],
                ),
              ),
          taskList.isEmpty ? EmptyScreen()   : Expanded(
                child: ListView.builder(
                  itemBuilder: (context, index) =>
                      InkWell(
                        onTap: () {
                          Navigator.of(context).push(
                            MaterialPageRoute(
                              builder: (context) => DetailsTaskScreen(
                                taskModel: taskList[index],
                              ),
                            ),
                          );
                        },
                        child: TaskItemWidget(taskModel: taskList[index])),
                  itemCount: taskList.length,
                ),
              ),
            ],
          ),
        ),
      ),

      floatingActionButton: FloatingActionButton(
        backgroundColor: Color(0xff24252C),
        shape: CircleBorder(),
        onPressed: () {
          showModalBottomSheet(
            isScrollControlled: true,
            context: context,
            builder: (context) => ShowBottomSheet(
              titleTask: titleTask,
              descriptionTask: taskDescription,
              onTapFlag: () {
                showDialog(
                  context: context,
                  builder: (context) => AlertDialogWidget(
                    onSelected: (index) {
                      setState(() {
                        priority = index;
                      });
                    },
                  ),
                );
              },

              onTapSend: () async {
                AppDialog.showDialogLoading(context);
                await FirebaseDatabase.addTask(
                      title: titleTask.text,
                      description: taskDescription.text,
                      date: selectedDate.toString(),
                      priority: priority.toString(),
                    )
                    .then((_) async{
                      Navigator.of(context).pop();  
                      titleTask.clear();
                      taskDescription.clear();
                      priority = 0;
                      selectedDate = DateTime.now();
                      Navigator.of(context).pop();
                     await getTask(); 
                      log('task added');
                    })
                    .catchError((error) {
                      Navigator.of(context).pop();
                      AppDialog.showDialogError(context, error.toString());
                    });
              },
            ),
          );
        },
        child: Icon(Icons.add, color: Color(0xff5F33E1), size: 30),
      ),
    );
  }

  Future<void> getTask() async {
    taskList = await FirebaseDatabase.getAllTasks();
      if (!mounted) return;
    setState(() {});
  }
}

class TaskItemWidget extends StatelessWidget {
  const TaskItemWidget({super.key, required this.taskModel});

  final TaskModel taskModel;
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10, vertical: 12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: Colors.black12),
      ),
      margin: EdgeInsets.symmetric(vertical: 10),
      child: Row(
        children: [
          Radio(value: true, groupValue: '', onChanged: (check) {}),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                taskModel.title,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w400,
                  color: Color(0xff24252C),
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              Text(
                ", ${taskModel.date.day}/${taskModel.date.month}/${taskModel.date.year}",
                style: TextStyle(
                  color: Color(0xff6E6A7C),
                  fontSize: 14,
                  fontWeight: FontWeight.w400,
                ),
              ),
            ],
          ),
          Spacer(),
          containerPriotryWidget(index: taskModel.priority, isSelected: false),
        ],
      ),
    );
  }
}
