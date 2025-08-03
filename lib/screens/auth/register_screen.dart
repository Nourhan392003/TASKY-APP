import 'package:flutter/material.dart';
import 'package:tasky_app/core/utils/app_dialog.dart';
import 'package:tasky_app/core/utils/validate_function.dart';
import 'package:tasky_app/data/firebase/firebase_auth.dart';
import 'package:tasky_app/screens/auth/login_screen.dart';
import 'package:tasky_app/widgets/material_button.dart';
import 'package:tasky_app/widgets/text_form_field.dart';
import 'package:tasky_app/widgets/text_rich.dart';

class RegisterScreen extends StatelessWidget {
  RegisterScreen({super.key});
  static String routeName = "RegisterScreen";
  final TextEditingController email = TextEditingController();
  final TextEditingController password = TextEditingController();
  final TextEditingController confirmPassword = TextEditingController();
  var userName = TextEditingController();
  final formKey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 16),
        child: Form(
          key: formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 122),
              Text(
                'Register',
                style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
              ),
              
              SizedBox(height: 53),
                
              Text(
                'User Name',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w300),
              ),
              textFormFieldWidget(
                vallidator: Validator.validateName,
                hintText: 'Enter your user name',
                controller: userName,
              ),
                SizedBox(height: 53),
              Text(
                'Email',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w300),
              ),
              textFormFieldWidget(
                vallidator: Validator.validateEmail,
                hintText: 'Enter your email',
                controller: email,
              ),
              SizedBox(height: 53),
              Text(
                'Password',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w300),
              ),
              textFormFieldWidget(
                vallidator: Validator.validatePassword,
                hintText: 'Enter  password',
                controller: password,
              ),
              SizedBox(height: 53),
              Text(
                'Confirm Password',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w300),
              ),
              textFormFieldWidget(
                controller: confirmPassword,
                vallidator: (value) =>
                    Validator.validateConfirmPassword(value, password.text),
                hintText: 'Confirm your password',
              ),
              SizedBox(height: 73),
              materialButtonWidget(
                title: 'Register',
                onPressed: () async {
                  //username.text,password.text=>from controller
                  //.text => عشان عوزاهم ك string
                  if (formKey.currentState!.validate()) {
                    AppDialog.showDialogLoading(context);
                    await FirebaseAuthUser.register(
                      email: email.text,
                      password: password.text,
                      userName: userName.text,
                      )
                        .then((_) {
                       
                          Navigator.of(context).pop();
                             email.clear();
                          password.clear();
                          confirmPassword.clear();
                        Navigator.of(context).pushReplacementNamed(LoginScreen.routeName);
                        })
                        .catchError((error) {
                          Navigator.of(context).pop();
                          AppDialog.showDialogError(context, error.toString());
                        });
                  }
                },
              ),
            ],
          ),
        ),
      ),

      floatingActionButton: TextRich(
        onTap: () => Navigator.of(context).pop(),
        title: 'Already have an account',
        subtitle: 'Login',
      ),
    );
  }
}
