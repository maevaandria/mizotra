import 'package:booking_app/components/ticket_view.dart';
import 'package:booking_app/data/ticket_data.dart';
import 'package:booking_app/data/view_data.dart';
import 'package:fluentui_icons/fluentui_icons.dart';
import 'package:flutter/material.dart';

class TicketList extends StatefulWidget {
  const TicketList({super.key});
  @override
  State<TicketList> createState() => _TicketList();
}

class _TicketList extends State<TicketList> {

  @override
  Widget build(BuildContext context) {
    ViewData().init(context);
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: SafeArea(
        child: Stack(
          children: [
            Padding(
              padding: const EdgeInsets.only(top: 100),
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    Container(
                      padding: EdgeInsets.all(15),
                      child: Column(
                        children: [
                          const Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                  "1 Result",
                                style: TextStyle(
                                  fontSize: 20,
                                ),
                              ),
                              IconButton(
                                  onPressed: null,
                                  icon: Icon(
                                    FluentSystemIcons.ic_fluent_filter_filled,
                                    size: 30,
                                  ),
                              )
                            ],
                          ),
                        ],
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(15),
                      child: Column(
                          children: tickets.map((element) => Column(
                            children: [
                              TicketView(
                                  element.cooperative,
                                  element.price,
                                  element.date,
                                  element.time,
                                  element.srcSymbole,
                                  element.src,
                                  element.destSymbole,
                                  element.dest
                              ),
                              SizedBox(height: ViewData.screenHeight! * 1/100,)
                            ],
                          )
                          ).toList(),
                        ),
                    ),
                  ],
                ),
              ),
            ),
            Positioned(
              child: Container(
                padding: const EdgeInsets.all(20),
                height: ViewData.screenHeight! * 10/100,
                width: ViewData.screenWidth!,
                decoration: const BoxDecoration(
                    color: Colors.blue,
                    borderRadius: BorderRadius.only(
                      bottomLeft: Radius.circular(20),
                      bottomRight: Radius.circular(20),
                    )
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text("TAN", textAlign: TextAlign.start, style: TextStyle(color: Colors.white, fontSize: 25, fontWeight: FontWeight.bold),),
                        SizedBox(
                          height: 2,
                          width: ViewData.screenWidth! * 25/100,
                          child: DecoratedBox(
                            decoration: BoxDecoration(
                              color: Colors.white,
                            ),
                          ),
                        ),
                        Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(50),
                            border: Border.all(color: Colors.white, width: 3),
                          ),
                          child: Icon(FluentSystemIcons.ic_fluent_arrow_right_filled, color: Colors.white, size: 20,),
                        ),
                        SizedBox(
                          height: 2,
                          width: ViewData.screenWidth! * 25/100,
                          child: DecoratedBox(
                            decoration: BoxDecoration(
                              color: Colors.white,
                            ),
                          ),
                        ),
                        Text("FRA", textAlign: TextAlign.start, style: TextStyle(color: Colors.white, fontSize: 25, fontWeight: FontWeight.bold),),
                      ],
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text("Antananarivo", style: TextStyle(color: Colors.white.withOpacity(0.6), fontSize: 15),),
                        Text("Fianarantsoa", style: TextStyle(color: Colors.white.withOpacity(0.6), fontSize: 15),),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}