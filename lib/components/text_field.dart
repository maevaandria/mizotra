import "package:flutter/material.dart";

import "../data/view_data.dart";

Widget textField(String hintText, IconData icon, TextEditingController controller, {IconData? suffIcon, bool isVisible = true, dynamic visibility}) => Container(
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
            onPressed: visibility,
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