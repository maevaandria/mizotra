import 'dart:async';
import 'package:booking_app/data/onboarding_data.dart';
import 'package:booking_app/data/view_data.dart';
import 'package:booking_app/login/sign_in.dart';
import 'package:booking_app/main.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

import '../screen/home.dart';

class OnbordingPage extends StatefulWidget {
  const OnbordingPage({super.key});
  @override
  State<OnbordingPage> createState() => _OnbordingPage();
}

class _OnbordingPage extends State<OnbordingPage>{

    final PageController _pageController = PageController();
    bool lastPage = false;

    Future setOnBoarding () async {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      onboarding = await prefs.setBool("onboarding", true);
    }

    @override
  void initState() {
    // TODO: implement initState
    super.initState();
    setOnBoarding();
  }

  @override
  Widget build(BuildContext context) {
    ViewData().init(context);
    return Scaffold(
      //backgroundColor: Colors.amber,
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              flex: 9,
                child: PageView.builder(
                  onPageChanged: (index) => setState(() {
                    lastPage = (index == onbordingData.length - 1);
                  }),
                  controller: _pageController,
                  itemCount: onbordingData.length,
                  itemBuilder: (context, index) => Column(
                    children: [
                      const SizedBox(height: 15,),
                      Text(onbordingData[index].text),
                      const SizedBox(height: 40,),
                      SizedBox(
                        height: ViewData.screenHeight! * 50/100,
                        width: ViewData.screenWidth! * 90/100,
                        child: Image.asset(
                          onbordingData[index].image,
                          fit: BoxFit.fill,
                        ),
                      ),
                      const SizedBox(height: 60,),
                      Text(onbordingData[index].title),
                      const SizedBox(height: 40,)
                    ],
                  ),
                )
            ),
            Expanded(
              child: lastPage ? getStarted() : Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  textButton(text: "Skip", onpressed: () => _pageController.animateToPage(
                    onbordingData.length - 1,
                    duration: const Duration(milliseconds: 300),
                    curve: Curves.easeInOut,
                  ),),
                  SmoothPageIndicator(
                    controller: _pageController,
                    count: onbordingData.length,
                    effect: const ExpandingDotsEffect(),
                  ),
                  textButton(
                      text: "Next",
                      onpressed: () => _pageController.nextPage(
                          duration: const Duration(milliseconds: 600),
                          curve: Curves.easeInOut,
                      ),
                  ),
                ],
              ),),
          ],
        ),
      )
    );
  }

  Widget textButton ({text, onpressed}) => TextButton(
    onPressed: onpressed,
    child: Text(
      text,
      style: const TextStyle(
          fontSize: 20,
          letterSpacing: 2,
          fontWeight: FontWeight.bold,
          color: Colors.black
      ),
    ),
  );
    Widget getStarted () => Padding(
      padding: const EdgeInsets.all(10),
      child: Container(
        width: ViewData.screenWidth! * .9,
        decoration: const BoxDecoration(
            color: Colors.green,
            borderRadius: BorderRadius.all(Radius.circular(10))
        ),
        child: TextButton(
            onPressed: () {
              Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => const SignIn()));
              Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => const Home()));
            },
            child: const Text(
              "Get Started",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                letterSpacing: 2,
              ),
            )
        ),
      ),
    );
}