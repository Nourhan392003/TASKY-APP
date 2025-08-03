import 'package:flutter/widgets.dart';
import 'package:tasky_app/core/constant/app_assets.dart';

class EmptyScreen extends StatelessWidget {
  const EmptyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
     children: [
       SizedBox(height: 90),
              Image.asset(AssetsConstant.empty),
              SizedBox(height: 15),
              Text(
                'What do you want to do today?',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w400,
                  color: Color(0xff24252C),
                ),
              ),
              SizedBox(height: 10),
              Text(
                'Tap + to add your tasks',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w400,
                  color: Color(0xff24252C),
                ),
              ),
     ],
    );
  }
}