import 'package:booking_app/components/struct_line.dart';
import 'package:booking_app/components/text_field.dart';
import 'package:booking_app/components/text_style.dart';
import 'package:booking_app/data/ticket_data.dart';
import 'package:booking_app/data/view_data.dart';
import 'package:booking_app/landing/ticket_List.dart';
import 'package:fluentui_icons/fluentui_icons.dart';
import 'package:flutter/material.dart';

class Ticket extends StatefulWidget{
  const Ticket({super.key});
  @override
  State<Ticket> createState() => _Ticket();
}

class _Ticket extends State<Ticket> {
  final ticket = tickets[0];
  String name = "";
  TextEditingController controller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Boarding Pass",),
        centerTitle: true,
        backgroundColor: Colors.blue,
      ),
      body: SafeArea(
        child: Container(
          margin: const EdgeInsets.all(20),
          width: ViewData.screenWidth!,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.1),
                blurRadius: 10,
              )
            ]
          ),
          child: Column(
            children: [
              Container(
                padding: EdgeInsets.all(10),
                width: ViewData.screenWidth!,
                decoration: const BoxDecoration(
                  color: Colors.amber,
                  borderRadius: BorderRadius.only(
                    topRight: Radius.circular(15),
                    topLeft: Radius.circular(15),
                  )
                ),
                child: Text(
                  "Kofmad Trans",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
              separate(colorTopGradient: Colors.amber, colorBottomGradient: Colors.white, colorRound: Colors.grey.shade300),
              Container(
                color: Colors.white,
                padding: const EdgeInsets.all(15),
                child: Column(
                  children: [
                    Row(
                      children: [
                        Text("From", style: textStyleFont(),),
                        SizedBox(width: ViewData.screenWidth! * 26/100,),
                        Text(ticket.date),
                        SizedBox(width: ViewData.screenWidth! * 29/100,),
                        Text("To", style: textStyleFont(),),
                      ],
                    ),
                    SizedBox(height: ViewData.screenHeight! * 1/ 100,),
                    Row(
                      children: [
                        Text(
                            ticket.srcSymbole,
                            style: textStyleSymbole()
                        ),
                        Expanded(child: Container()),
                        Container(
                          padding: const EdgeInsets.all(3),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(50),
                            border: Border.all(color: Colors.blue, width: 3),
                          ),
                        ),
                        brokenLine(colorLine: Colors.blue, layout: 7, width: 3),
                        Container(
                          padding: const EdgeInsets.all(3),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(50),
                            border: Border.all(color: Colors.blue, width: 3),
                          ),
                        ),
                        Expanded(child: Container()),
                        Text(ticket.destSymbole,style: textStyleSymbole(),)
                      ],
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(ticket.src),
                        Container(),
                        Text(ticket.time),
                        Container(),
                        Text(ticket.dest),
                      ],
                    )
                  ],
                ),
              ),
              separate(colorTopGradient: Colors.white, colorBottomGradient: Colors.white, colorBrokenLine: Colors.grey.shade300),
              Container(
                padding: EdgeInsets.all(15),
                color: Colors.white,
                child: Column(
                  children: [
                    align("Passenger Name"),
                    input(name, pressed: true),
                    SizedBox(height: ViewData.screenHeight! * 1/100,),
                    align("Seat"),
                    input("ok", pressed: false),
                  ],
                ),
              )
            ],
          ),
        ),
      ),
    );
  }

  Widget separate ({Color? colorTopGradient, Color? colorBottomGradient, Color? colorRound, Color? colorBrokenLine}) => Stack(
    children: [
      Container(
        width: ViewData.screenWidth!,
        height: ViewData.screenHeight! * 2 / 100,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            stops: [0.5, 0.5],
            colors: [
              colorTopGradient?? Colors.amber,
              colorBottomGradient ?? Colors.white,
            ],
          ),
        ),
      ),
      Row(
        children: [
          round(radius: const BorderRadius.only(topRight: Radius.circular(50), bottomRight: Radius.circular(50)), color: colorRound??Colors.grey.shade300),
          brokenLine(colorLine: colorBrokenLine??Colors.black.withOpacity(0.4), layout: 9, width: 5),
          round(radius: const BorderRadius.only(topLeft: Radius.circular(50), bottomLeft: Radius.circular(50)), color: colorRound??Colors.grey.shade300),
        ],
      ),
    ],
  );
  Widget input(String text, {bool pressed = true}) => Row(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    children: [
      Container(
        padding: const EdgeInsets.all(2),
        decoration: const BoxDecoration(
            border: Border(
                bottom: BorderSide(
                    color: Colors.black,
                    width: 2
                )
            )
        ),
        child: Text(text == "" ? "Empty" : text),
      ),
      Container(
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(15),
            color: Colors.grey.shade200
        ),
        child: IconButton(
          onPressed: pressed ? () => showDialog(
            context: context,
            builder: (context) => AlertDialog(
              title: Text("Passenger Name"),
              titleTextStyle: const TextStyle(
                color: Colors.black,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
              content: textField("Name", Icons.person, controller),
              actions: [
                TextButton(
                  onPressed: () {
                    Navigator.pop(context);
                    controller.clear();
                  },
                  child: Text("Cancel"),
                ),
                TextButton(
                  onPressed: () {
                    setState(() {
                      name = controller.text;
                      controller.clear();
                    });
                    Navigator.pop(context);
                  },
                  child: Text("submit")
                ),
              ],
            )
          ) : () => Navigator.push(context, MaterialPageRoute(builder: (context) => const TicketList())),
          icon: Icon(FluentSystemIcons.ic_fluent_edit_filled),
          iconSize: 15,
          splashColor: Colors.amber,
          splashRadius: 10,
        ),
      )
    ],
  );
  Widget align(String text) => Align(
      alignment: Alignment.topLeft,
      child: Text(
        text,
        style: const TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w500
        ),
      )
  );
}