import "package:flutter/material.dart";
import "../data/view_data.dart";

Widget brokenLine({Color? colorLine, int? layout, double? width}) => Expanded(
  flex: 3,
  child: SizedBox(
    child: LayoutBuilder(
        builder: (BuildContext context, BoxConstraints constraints) => Flex(
          direction: Axis.horizontal,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: List.generate((constraints.constrainWidth() / layout!).floor(), (index) => SizedBox(width: width, height: 2, child: DecoratedBox(decoration: BoxDecoration(color: colorLine),),)),
        )
    ),
  ),
);

Widget round({BorderRadius? radius, Color? color}) => Container(
  width: ViewData.screenWidth! * 3/100,
  height: ViewData.screenHeight! * 2/100,
  decoration: BoxDecoration(
    color: color ?? Colors.black.withOpacity(0.05),
    borderRadius: radius,
  ),
);