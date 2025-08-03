import 'package:flutter/material.dart';
import 'package:tasky_app/core/constant/app_assets.dart';
import 'package:tasky_app/widgets/text_form_field.dart';

class ShowBottomSheet extends StatelessWidget {
   const ShowBottomSheet({super.key, this.onTapTimer, this.onTapFlag, this.onTapSend, required this.titleTask, required this.descriptionTask});
  final void Function()? onTapTimer;
  final void Function()? onTapFlag;
  final void Function()? onTapSend;
  final TextEditingController titleTask;
  final TextEditingController descriptionTask;
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: EdgeInsets.only(
        left: 16,
        right: 16,
        //resolve the keyboard=>responsive app
        bottom: MediaQuery.of(context).viewInsets.bottom,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: 25),
          Text(
            'Add Task',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Color(0xff24252C),
            ),
          ),
          textFormFieldWidget(
            controller: titleTask,
            hintText: 'Do math homework'),
          SizedBox(height: 14),
          Text( 
            'Description',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w400,
              color: Color(0xff6E6A7C),
            ),
          ),
          SizedBox(height: 14),
          textFormFieldWidget(
            controller: descriptionTask,
            hintText: 'Enter your description'),
          SizedBox(height: 17),
          Row(
          children: [
            GestureDetector(
              onTap: onTapTimer,
              child: ImageIcon(
                AssetImage(AssetsConstant.timerIcon),),
            ),
            SizedBox(width: 10),
            GestureDetector(
              onTap: onTapFlag,
              child: Image.asset(AssetsConstant.flagIcon),
            ),
            Spacer(),
            GestureDetector(
              onTap: onTapSend,
              child: Image.asset(AssetsConstant.sendIcon),
            ),
          ],
                    ),
          SizedBox(height: 25),
        ],
      ),
    );
  }
}
