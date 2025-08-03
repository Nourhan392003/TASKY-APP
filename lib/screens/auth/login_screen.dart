import 'package:flutter/material.dart';
import 'package:tasky_app/core/utils/app_dialog.dart';
import 'package:tasky_app/core/utils/validate_function.dart';
import 'package:tasky_app/data/firebase/firebase_auth.dart';
import 'package:tasky_app/screens/auth/register_screen.dart';
import 'package:tasky_app/widgets/material_button.dart';
import 'package:tasky_app/widgets/text_form_field.dart';
import 'package:tasky_app/widgets/text_rich.dart';
import '../Home/widget/home_screen.dart';

class LoginScreen extends StatelessWidget {
  LoginScreen({super.key});
  static String routeName = 'LoginScreen';

  final TextEditingController email = TextEditingController();
  final TextEditingController password = TextEditingController();
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Form(
          key: formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 122),
              const Text(
                'Login',
                style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 53),
              const Text(
                'Email',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w300),
              ),
              textFormFieldWidget(
                vallidator: Validator.validateEmail,
                hintText: 'Enter your email',
                controller: email,
              ),
              const SizedBox(height: 53),
              const Text(
                'Password',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w300),
              ),
              textFormFieldWidget(
                vallidator: Validator.validatePassword,
                hintText: 'Enter password',
                controller: password,
              ),
              const SizedBox(height: 73),
              materialButtonWidget(
                title: 'Login',
                onPressed: () async {
                  final currentContext =
                      context; // لحماية الـ context بعد await

                  if (formKey.currentState!.validate()) {
                    AppDialog.showDialogLoading(currentContext);

                    try {
                      await FirebaseAuthUser.login(
                        email.text.trim(),
                        password.text.trim(),
                      );

                      // مسح البيانات
                      email.clear();
                      password.clear();

                      Navigator.of(currentContext).pop(); // غلق اللودينج

                      // التنقل بعد الإطار الحالي
                      WidgetsBinding.instance.addPostFrameCallback((_) {
                        Navigator.of(currentContext).pushNamedAndRemoveUntil(
                          HomeScreen.routeName,
                          (route) => false,
                        );
                      });
                      
                    } catch (error) {
                      Navigator.of(currentContext).pop();
                      AppDialog.showDialogError(
                        currentContext,
                        error.toString(),
                      );
                    }
                  }
                },
              ),
              const SizedBox(height: 20),
              Center(
                child: TextRich(
                  onTap: () =>
                      Navigator.of(context).pushNamed(RegisterScreen.routeName),
                  title: 'Don\'t have an account?',
                  subtitle: 'Sign up',
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
