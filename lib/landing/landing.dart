import 'package:animated_splash_screen/animated_splash_screen.dart';
import 'package:booking_app/landing/onboarding_page.dart';
import 'package:booking_app/login/sign_in.dart';
import 'package:booking_app/main.dart';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:page_transition/page_transition.dart';

class Landing extends StatelessWidget {
  const Landing({super.key});

  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return AnimatedSplashScreen(
      splash: Center(
        child: Column(
          children: [
            Center(
              child: LottieBuilder.asset(
                "assets/splash/Animation - 1723457118912.json",
                width: MediaQuery.of(context).size.width * 0.6,
              ),
            ),
            const Text(
              "Mi-Zotra",
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 30,
                color: Colors.white
              ),
            ),
          ],
        ),
      ),
      animationDuration: const Duration(seconds: 1),
      splashIconSize: 400,
      splashTransition: SplashTransition.scaleTransition,
      pageTransitionType: PageTransitionType.rightToLeft,
      backgroundColor: Colors.blueAccent,
      nextScreen: onboarding == true ? const SignIn() : const OnbordingPage(),
    );
  }
}