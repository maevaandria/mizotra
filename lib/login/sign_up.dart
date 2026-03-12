import 'package:booking_app/screen/home.dart';
import 'package:flutter/material.dart';

import '../data/view_data.dart';

class SignUp extends StatefulWidget {
  const SignUp({super.key});
  @override
  State<SignUp> createState() => _SignUp();
}

class _SignUp extends State<SignUp> {
  bool _isVisible = false;

  final TextEditingController _username = TextEditingController();
  final TextEditingController _password = TextEditingController();

  @override
  Widget build(BuildContext context) {
    ViewData().init(context);
    return Scaffold(
      body: SingleChildScrollView(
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
                  "Create your account",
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
                      textField("Name", Icons.person_2_outlined, _username),
                      SizedBox(height: ViewData.screenHeight! * 3/100,),
                      textField("Email Adress", Icons.email, TextEditingController()),
                      SizedBox(height: ViewData.screenHeight! * 3/100,),
                      textField("Password", Icons.lock_outline, _password, suffIcon: _isVisible ? Icons.visibility : Icons.visibility_off, isVisible: _isVisible),
                    ],
                  ),
                ),
                SizedBox(height: ViewData.screenHeight! * 3/100,),
                textButton("Sign up", colors: Colors.green),
                SizedBox(height: ViewData.screenHeight! * 0.5/100,),
                textButton("Already have an account", colorText: Colors.black, border: true),
              ],
            )
        ),
      ),
    );
  }

  Widget textButton(String text, {Color? colors, Color colorText = Colors.white, bool border = false}) => Padding(
    padding: const EdgeInsets.only(left: 10, right: 10),
    child: TextButton(
      onPressed: (text == "Already have an account") ? () => Navigator.pop(context) : () => Navigator.push(context, MaterialPageRoute(builder: (context) => const Home())),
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
  Widget textField(String hintText, IconData icon, TextEditingController controller, {IconData? suffIcon, bool isVisible = true}) => Container(
    alignment: Alignment.center,
    height: ViewData.screenHeight! * 8/100,
    decoration: BoxDecoration(
        color: Colors.grey.shade200,
        borderRadius: BorderRadius.circular(10),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 5,
          )
        ]
    ),
    child: TextField(
      controller: controller,
      obscureText: isVisible ? false : true,
      style: const TextStyle(
        fontSize: 20,
        fontWeight: FontWeight.bold,
      ),
      decoration: InputDecoration(
          prefixIcon: Icon(icon),
          suffixIcon: IconButton(
              onPressed: (){
                setState(() {
                  _isVisible = !_isVisible;
                });
              },
              icon: Icon(suffIcon)
          ),
          border: InputBorder.none,
          hintText: hintText,
          hintStyle: const TextStyle(
              color: Colors.grey,
              fontSize: 20,
              fontFamily: "monospace"
          )
      ),
    ),
  );
}