import 'package:flutter/material.dart';
import '../models/task.dart';
import '../widgets/task_card.dart';


class TasksScreen extends StatefulWidget {

  final DateTime date;

  const TasksScreen({
    super.key,
    required this.date,
  });


  @override
  State<TasksScreen> createState() => _TasksScreenState();

}



class _TasksScreenState extends State<TasksScreen> {


  List<Task> tasks = [];


  void addTask(){


    TextEditingController controller =
    TextEditingController();


    showDialog(

      context: context,

      builder: (context){

        return AlertDialog(

          title: const Text(
              "Adicionar tarefa"
          ),


          content: TextField(

            controller: controller,

            decoration: const InputDecoration(
              hintText: "Digite a tarefa",
            ),

          ),


          actions:[

            ElevatedButton(

              onPressed:(){

                if(controller.text.isNotEmpty){

                  setState((){

                    tasks.add(
                      Task(
                        title: controller.text,
                      ),
                    );

                  });

                }


                Navigator.pop(context);

              },


              child: const Text(
                  "Adicionar"
              ),

            )

          ],

        );

      },

    );

  }



  @override
  Widget build(BuildContext context) {


    tasks.sort((a,b){

      if(a.completed != b.completed){

        return a.completed ? 1 : -1;

      }

      return a.title.compareTo(b.title);

    });


    return Scaffold(


      appBar: AppBar(

        title: Text(
            "${widget.date.day}/${widget.date.month}"
        ),

      ),


      floatingActionButton: FloatingActionButton(

        onPressed: addTask,

        child: const Icon(
          Icons.add,
        ),

      ),


      body: ListView.builder(

        itemCount: tasks.length,


        itemBuilder:(context,index){


          return TaskCard(

            task: tasks[index],


            remove:(){

              setState((){

                tasks.removeAt(index);

              });

            },


            change:(){

              setState((){

                tasks[index].completed =
                !tasks[index].completed;

              });

            },

          );


        },

      ),

    );


  }

}