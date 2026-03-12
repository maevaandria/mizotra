import 'package:booking_app/components/text_field.dart';
import 'package:booking_app/components/ticket_view.dart';
import 'package:booking_app/data/view_data.dart';
import 'package:booking_app/landing/ticket_list.dart';
import 'package:flutter/material.dart';

class Home extends StatefulWidget{
  const Home({super.key});
  @override
  State<Home> createState() => _Home();
}

class _Home extends State<Home> {

  String textDate = "Date";
  String textTime = "time";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: SafeArea(
          child: Stack(
            children: [
              Container(
                height: ViewData.screenHeight! * 30/100,
                decoration: const BoxDecoration(
                  color: Colors.blue,
                  borderRadius: BorderRadius.only(
                    bottomLeft: Radius.circular(20),
                    bottomRight: Radius.circular(20)
                  )
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(left: 20, right: 20),
                child: Column(
                  children: [
                    SizedBox(height: ViewData.screenHeight! * 1/100,),
                    const Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text("Logo Ispm"),
                        Icon(Icons.notifications),
                      ],
                    ),
                    SizedBox(height: ViewData.screenHeight! * 2/ 100,),
                    Container(
                      alignment: Alignment.topLeft,
                      child: const Text(
                        "Securely Book\nyour Flight Ticket",
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 40,
                        ),
                      ),
                    ),
                    SizedBox(height: ViewData.screenHeight! * 4/100,),
                    Container(
                      padding: const EdgeInsets.all(15),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(15),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.3),
                            blurRadius: 5,
                            offset: const Offset(3,2)
                          )
                        ]
                      ),
                      child: Column(
                        children: [
                          textField("From", Icons.start, TextEditingController()),
                          SizedBox(height: ViewData.screenHeight! * 2/100,),
                          textField("To", Icons.start, TextEditingController()),
                          SizedBox(height: ViewData.screenHeight! * 2/100,),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              textButton1(text: textDate, icon: Icons.calendar_month, date: true),
                              textButton1(text: textTime, icon: Icons.access_time_filled, date: false),
                            ],
                          ),
                          SizedBox(height: ViewData.screenHeight! * 3/100,),
                          textButton2("Search", colors: Colors.blue, colorText: Colors.white)
                        ],
                      ),
                    ),
                    SizedBox(height: ViewData.screenHeight! * 3/100,),
                    const TicketView("kofmad", 1000, "2024-02-19", "10:50 AM", "TAN" , "Antananarivo", "FRA", "Fianarantsoa"),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget textButton1({IconData? icon, required String text, bool? date}) => Container(
    width: ViewData.screenWidth! * 40/100,
    height: ViewData.screenHeight! * 7/100,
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
    child: TextButton(
      onPressed: (date == true) ? () async{
        final DateTime? dateTime = await showDatePicker(
        context: context,
        firstDate: DateTime(2000),
        lastDate: DateTime(3000)
        );
        if (dateTime != null){
          setState(() {
            textDate = dateTime.toString().split(' ')[0];
          });
        }
      } : () async {
        final TimeOfDay? time = await showTimePicker(
            context: context,
            initialTime: TimeOfDay.now(),
        );
        if (time != null){
          setState(() {
            textTime = time.toString().split('(')[1];
            textTime = textTime.substring(0, textTime.length - 1);
          });
        }
      },
      child: Row(
        children: [
          Icon(icon, color: Colors.grey,),
          SizedBox(width: ViewData.screenWidth! * 2/100,),
          Text(
            text,
            style: const TextStyle(
              color: Colors.grey,
                fontSize: 22,
                fontWeight: FontWeight.bold
            ),
          ),
        ],
      ),
    ),
  );
  Widget textButton2(String text, {Color? colors, Color colorText = Colors.white, bool border = false}) => TextButton(
    onPressed: (){
      Navigator.push(context, MaterialPageRoute(builder: (context) => const TicketList()));
    },
    child: Container(
        alignment: Alignment.center,
        height: ViewData.screenHeight! * 6/100,
        width: ViewData.screenWidth!,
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
  );
}