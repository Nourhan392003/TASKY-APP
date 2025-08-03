import 'package:flutter/material.dart';

class materialButtonWidget extends StatelessWidget {
   const materialButtonWidget({super.key, required this.onPressed, required this.title,  this.colorBg, this.textColor});
final void Function() onPressed;
final String title;
final Color? colorBg;  
final Color? textColor;
  @override
  Widget build(BuildContext context) {
    return MaterialButton(
      onPressed: onPressed,
      color:colorBg?? Color(0xff5F33E1),
      minWidth: double.infinity,
      height: 48,
      child: Text(
        title,
        style: TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.bold,
          color: textColor?? Colors.white,
        ),
      ),
    );
  }
}
