import 'package:flutter/material.dart';
import 'package:table_calendar/table_calendar.dart';
import 'tasks_screen.dart';


class CalendarScreen extends StatefulWidget {

  const CalendarScreen({super.key});


  @override
  State<CalendarScreen> createState() => _CalendarScreenState();

}



class _CalendarScreenState extends State<CalendarScreen> {


  DateTime selectedDay = DateTime.now();


  @override
  Widget build(BuildContext context) {


    return Scaffold(

      appBar: AppBar(

        title: const Text(
          "Calendário",
        ),

      ),


      body: Column(

        children: [


          const SizedBox(height:20),


          const Text(

            "Olá Augusto 👋\nEscolha um dia",

            textAlign: TextAlign.center,


            style: TextStyle(

              fontSize:24,

              fontWeight:FontWeight.bold,

            ),

          ),


          TableCalendar(

            firstDay: DateTime.utc(2020),

            lastDay: DateTime.utc(2030),

            focusedDay: selectedDay,


            selectedDayPredicate: (day){

              return isSameDay(
                selectedDay,
                day,
              );

            },


            onDaySelected: (selected, focused){


              setState((){

                selectedDay = selected;

              });


              Navigator.push(

                context,

                MaterialPageRoute(

                  builder:(context)=>

                      TasksScreen(
                        date:selectedDay,
                      ),

                ),

              );


            },

          ),


        ],

      ),

    );

  }

}