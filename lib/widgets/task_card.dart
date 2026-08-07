import 'package:flutter/material.dart';
import '../models/task_model.dart';


class TaskCard extends StatelessWidget {

  final Task task;
  final Function(bool?) onChanged;

  const TaskCard({
    super.key,
    required this.task,
    required this.onChanged,
  });



  @override
  Widget build(BuildContext context) {


    return Card(

      margin: const EdgeInsets.only(bottom:12),

      child: ListTile(

        leading: CircleAvatar(

          backgroundColor:
          task.priority=="High"
              ? Colors.red
              : Colors.orange,

          child: const Icon(
            Icons.check,
            color: Colors.white,
          ),

        ),


        title: Text(

          task.title,

          style: TextStyle(

            fontWeight: FontWeight.bold,

            decoration:
            task.completed
                ? TextDecoration.lineThrough
                : null,

          ),

        ),


        subtitle: Text(
          "${task.category} • ${task.priority}",
        ),


        trailing:
        Checkbox(

          value: task.completed,

          onChanged:onChanged,

        ),


      ),

    );

  }
}