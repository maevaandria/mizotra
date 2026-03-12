import 'package:flutter/material.dart';

class ViewData{
  static double? screenHeight;
  static double? screenWidth;
  static MediaQueryData? _mediaQueryData;

  void init(BuildContext context){
    _mediaQueryData = MediaQuery.of(context);
    screenHeight = _mediaQueryData!.size.height;
    screenWidth = _mediaQueryData!.size.width;
  }
}