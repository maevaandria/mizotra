import 'package:booking_app/components/bottom_navigation.dart';
import 'package:booking_app/data/view_data.dart';
import 'package:booking_app/login/sign_up.dart';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

import '../components/text_field.dart';

class SignIn extends StatefulWidget {
  const SignIn({super.key});

  @override
  State<SignIn> createState() => _SignIn();
}

class _SignIn extends State<SignIn> with SingleTickerProviderStateMixin{
  bool _isVisible = false;
  final TextEditingController _username = TextEditingController();
  final TextEditingController _password = TextEditingController();
  late AnimationController controller;
  visibility() => setState(() {
    _isVisible = !_isVisible;
  });

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    controller = AnimationController(
      vsync: this,
    );
    
    controller.addStatusListener((status) async {
      if (status == AnimationStatus.completed) {
        Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => const BottomNavigation()));
        controller.reset();
      }
    });
  }

  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    controller.dispose();
  }

  @override
  Widget build(BuildContext context) {
    ViewData().init(context);
    return Scaffold(
      body: GestureDetector(
        onTap: (){
          FocusScope.of(context).unfocus();
        },
        child: SingleChildScrollView(
          child: SafeArea(
              child: Column(
                children: [
                  SizedBox(height: ViewData.screenHeight! * 1/100,),
                  Container(
                    alignment: Alignment.center,
                    height: ViewData.screenHeight! * 25/100,
                    child: Image.asset(
                      "assets/images/login.jpg",
                    ),
                  ),
                  SizedBox(height: ViewData.screenHeight! * 2/100,),
                  const Text(
                    "Log your account",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w600,
                      letterSpacing: 2,
                      fontFamily: 'poppins',
                    ),
                    textAlign: TextAlign.center,
                  ),
                  Padding(
                    padding: const EdgeInsets.only(right: 25, left: 25),
                    child: Column(
                      children: [
                        SizedBox(height: ViewData.screenHeight! * 3/100,),
                        textField("Username", Icons.person_2_outlined, _username),
                        SizedBox(height: ViewData.screenHeight! * 3/100,),
                        textField("Password", Icons.lock_outline, _password, suffIcon: _isVisible ? Icons.visibility : Icons.visibility_off, isVisible: _isVisible, visibility: visibility()),
                        SizedBox(height: ViewData.screenHeight! * 2/100,),
                        Container(
                          alignment: Alignment.centerRight,
                          child: const Text(
                            "Forgot password?",
                            textAlign: TextAlign.end,
                            style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                        SizedBox(height: ViewData.screenHeight! * 3/100,),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Container(
                              color: Colors.black.withOpacity(0.2),
                              height: 2,
                              width: ViewData.screenWidth! * 33/100,
                            ),
                            const Text(
                              "Or sign with",
                               style: TextStyle(),
                            ),
                            Container(
                              color: Colors.black.withOpacity(0.2),
                              height: 2,
                              width: ViewData.screenWidth! * 33/100,
                            ),
                          ],
                        ),
                        SizedBox(height: ViewData.screenHeight! * 1.5/100,),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children: [
                            icon("assets/images/google.png"),
                            icon("assets/images/fb.png"),
                            icon("assets/images/whatsapp.png"),
                          ],
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: ViewData.screenHeight! * 3/100,),
                  textButton("Sign in", colors: Colors.green),
                  SizedBox(height: ViewData.screenHeight! * 0.5/100,),
                  textButton("Create account", colorText: Colors.black, border: true, instance: const SignUp()),
                ],
              )
          ),
        ),
      ),
    );
  }
  Widget textButton(String text, {Color? colors, Color colorText = Colors.white, bool border = false, dynamic instance}) => Padding(
    padding: const EdgeInsets.only(left: 10, right: 10),
    child: TextButton(
      onPressed: instance == null ? ()=> setState(() => successDialog()) : ()=> Navigator.push(context, MaterialPageRoute(builder: (context) => instance)),
      child: Container(
          alignment: Alignment.center,
          height: ViewData.screenHeight! * 6/100,
          width: ViewData.screenWidth,
          decoration: BoxDecoration(
            color: colors,
            borderRadius: BorderRadius.circular(10),
            border: border == true ? Border.all(
              color: Colors.black,
              width: 3,
            ) : null,
          ),
          child: Text(
            text,
            style: TextStyle(
                color: colorText,
                fontSize: 20,
                fontWeight: FontWeight.bold
            ),
          )
      ),
    ),
  );
  Widget icon (String image) => Container(
    padding: const EdgeInsets.all(10),
    height: ViewData.screenHeight! * 6/100,
    decoration: BoxDecoration(
        color: Colors.white60,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.2),
            blurRadius: 10,
            offset: const Offset(3,9)
          )
        ],
        borderRadius: BorderRadius.circular(15)
    ),
    child: Image.asset(image),
  );
  successDialog() => showDialog(
      barrierDismissible: false,
      context: context,
      builder: (context) => Dialog(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Lottie.asset(
                "assets/splash/Success.json",
                repeat: false,
                controller: controller,
                onLoaded: (composition){
                  controller.duration = composition.duration;
                  controller.forward();
                }
            ),
            const Text("Success"),
            const SizedBox(height: 15,),
          ],
        ),
      )
  );
}