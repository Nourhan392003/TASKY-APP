import 'package:flutter/material.dart';

class textFormFieldWidget extends StatelessWidget {
  textFormFieldWidget({super.key, required this.hintText, this.controller, this.vallidator});
  final String hintText;
  final TextEditingController? controller;
  final String? Function(String?)? vallidator;
  var formState = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      validator: vallidator,
      decoration: InputDecoration(
        
        hintText: hintText,
        hintStyle: TextStyle(color: Colors.grey, fontSize: 14),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(color: Colors.blue),
        ),

        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(color: Color(0xff6E6A7C)),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(color: Colors.red),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(color: Colors.red),
        ),
      ),
    );
  }
}
