import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:finalproject/home.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 3), () {
      Navigator.pushReplacementNamed(context, "onboarding");
    });
  }
  @override
Widget build(BuildContext context) {
  double width = MediaQuery.of(context).size.width;

  return Scaffold(
    backgroundColor: const Color(0xff5f33E1),
    body: Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Flexible(
              child: FadeInLeft(
                child: Image.asset(
                  "assets/images/android11.png",
                  fit: BoxFit.contain,
                ),
              ),
            ),
            const SizedBox(width: 10),
            Flexible(
              child: BounceInDown(
                child: Image.asset(
                  "assets/images/android12.png",
                  fit: BoxFit.contain,
                ),
              ),
            ),
          ],
        ),
      ),
    ),
  );
}

}