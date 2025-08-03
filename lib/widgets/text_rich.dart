import 'package:flutter/material.dart';

class TextRich extends StatelessWidget {
   const TextRich({super.key, this.onTap, required this.title, required this.subtitle});
   //nullable without required ==> this.onTap يعنى مش هيجبرنى اعملها 
final void Function()? onTap;
final String? title;
final String? subtitle;

  @override
  Widget build(BuildContext context) {
    return  Align(
      alignment: Alignment.bottomCenter,
      child: GestureDetector(
          onTap: onTap,
          child: Text.rich(TextSpan(children: [
          TextSpan(text: title!,style: TextStyle(color: Color(0xff6E6A7C), fontSize: 15), ),
          TextSpan(text: subtitle,style: TextStyle(color: Color(0xff5F33E1), fontSize: 13)),
        ]),     
          style: TextStyle(fontSize: 15,color: Colors.grey[800],fontWeight: FontWeight.w300),
           ),
      
        ),
    );
    
    
  }
}