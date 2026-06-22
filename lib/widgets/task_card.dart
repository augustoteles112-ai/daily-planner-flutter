import 'package:flutter/material.dart';
import '../models/task.dart';

class TaskCard extends StatelessWidget {

  final Task task;
  final VoidCallback remove;
  final VoidCallback change;

  const TaskCard({
    super.key,
    required this.task,
    required this.remove,
    required this.change,
  });


  @override
  Widget build(BuildContext context) {

    return Card(

      margin: const EdgeInsets.all(10),

      child: ListTile(

        leading: Checkbox(

          value: task.completed,

          onChanged: (value){
            change();
          },

        ),


        title: Text(

          task.title,

          style: TextStyle(

            decoration: task.completed
                ? TextDecoration.lineThrough
                : null,

          ),

        ),


        trailing: IconButton(

          icon: const Icon(
            Icons.delete,
            color: Colors.red,
          ),

          onPressed: remove,

        ),

      ),

    );

  }
}