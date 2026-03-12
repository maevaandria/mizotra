import 'package:booking_app/components/struct_line.dart';
import 'package:booking_app/components/ticket.dart';
import 'package:booking_app/data/view_data.dart';
import 'package:flutter/material.dart';

class TicketView extends StatefulWidget {

  final String cooperative;
  final int price;
  final String date;
  final String time;
  final String srcSymbole;
  final String src;
  final String destSymbole;
  final String dest;


  const TicketView(
    this.cooperative,
    this.price,
    this.date,
    this.time,
    this.srcSymbole,
    this.src,
    this.destSymbole,
    this.dest,
    {super.key}
  );

  @override
  State<StatefulWidget> createState() => _TicketView();
}

class _TicketView extends State<TicketView> {
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: (){
        Navigator.push(context, MaterialPageRoute(builder: (context) => const Ticket()));
      },
      child: Container(
        width: ViewData.screenWidth!,
        decoration: BoxDecoration(
          color: Theme.of(context).scaffoldBackgroundColor,
            borderRadius: BorderRadius.circular(15),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.3),
              blurRadius: 20,
            )
          ]
        ),
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(15),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(widget.cooperative),
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(15),
                      color: Colors.green,
                    ),
                    child: Text(
                      widget.price.toString(),
                      style: const TextStyle(
                        fontSize: 20
                      ),
                    ),
                  )
                ],
              ),
            ),
            Row(
              children: [
                round(radius: const BorderRadius.only(topRight: Radius.circular(50), bottomRight: Radius.circular(50))),
                brokenLine(colorLine: Colors.black.withOpacity(0.1), layout: 9, width: 5),
                round(radius: const BorderRadius.only(topLeft: Radius.circular(50), bottomLeft: Radius.circular(50))
                ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.all(15),
              child: Column(
                children: [
                  Row(
                    children: [
                      Text("From", style: textStyleFont(),),
                      SizedBox(width: ViewData.screenWidth! * 26/100,),
                      Text(widget.date),
                      SizedBox(width: ViewData.screenWidth! * 29/100,),
                      Text("To", style: textStyleFont(),),
                    ],
                  ),
                  SizedBox(height: ViewData.screenHeight! * 1/ 100,),
                  Row(
                    children: [
                      Text(
                        widget.srcSymbole,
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
                      Text(widget.destSymbole,style: textStyleSymbole(),)
                    ],
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(widget.src),
                      Container(),
                      Text(widget.time),
                      Container(),
                      Text(widget.dest),
                    ],
                  )
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
  TextStyle textStyleSymbole () => const TextStyle(
    fontSize: 20,
    fontWeight: FontWeight.bold,
  );
  TextStyle textStyleFont () => const TextStyle(
    fontSize: 15,
    fontWeight: FontWeight.w400,
  );
}