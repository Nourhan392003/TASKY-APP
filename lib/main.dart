import 'package:flutter/material.dart';
import 'package:tasky_app/core/utils/app_shared_prefrance.dart';
import 'package:tasky_app/screens/Home/widget/home_screen.dart';
import 'package:tasky_app/screens/auth/asplash_screen.dart';
import 'package:tasky_app/screens/auth/login_screen.dart';
import 'package:tasky_app/screens/auth/register_screen.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await AppSharedPrefrance.initSharedPrefrence();
  String routeName = LoginScreen.routeName;
  AppSharedPrefrance.savedData('uid', '').then((value) => (value));
  AppSharedPrefrance.getData('uid').then((value) {
    if (value != null) {
      ("user id: $value");
      routeName = HomeScreen.routeName;
    }
  });

  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  //log(FirebaseAuth.instance.currentUser?.uid ?? "");
  runApp(MyApp(routeName: routeName));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key, required this.routeName});
  final String routeName;

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: routeName,
      routes: {
        SplashScreen.routeName: (context) => SplashScreen(),
        LoginScreen.routeName: (context) => LoginScreen(),
        RegisterScreen.routeName: (context) => RegisterScreen(),
        HomeScreen.routeName: (context) => HomeScreen(),
    
      },
    );
  }
}
