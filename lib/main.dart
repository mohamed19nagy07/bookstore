import 'package:flutter/material.dart';

import 'signup.dart';
import 'login.dart';
import 'welcome.dart';
import 'home.dart';
import 'splash_screen.dart';
import 'onboarding.dart';
import 'notification.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: "onboarding",
      routes: {
        "login": (context) => login(),
        "signup": (context) => signup(),
        "home": (context) => home(),
        "welcomescreen": (context) => welcome(),
        "splashscreen": (context) => SplashScreen(),
        "onboarding": (context) => onBoarding(),
        "notification" :(context) => notification(),
      },
    );
  }
}
