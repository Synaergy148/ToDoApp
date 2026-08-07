import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:table_calendar/table_calendar.dart';

import '../models/task_model.dart';


class CalendarScreen extends StatefulWidget {

  const CalendarScreen({super.key});


  @override
  State<CalendarScreen> createState()
  => _CalendarScreenState();

}



class _CalendarScreenState
    extends State<CalendarScreen>{

  DateTime focusedDay = DateTime.now();

  DateTime? selectedDay;
  final taskBox=Hive.box<Task>("tasks");

  @override
  Widget build(BuildContext context){
    final selectedTasks = taskBox.values.where((task) {

      if (selectedDay == null) return false;

      return task.dueDate.year == selectedDay!.year &&
          task.dueDate.month == selectedDay!.month &&
          task.dueDate.day == selectedDay!.day;

    }).toList();
    return Scaffold(

      appBar: AppBar(

        title: const Text(
          "Calendar",
          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),

      ),


      body: Padding(

        padding: const EdgeInsets.all(16),

        child: Column(

          children: [

            Card(

              elevation: 3,

              child: TableCalendar(

                focusedDay: focusedDay,

                firstDay:
                DateTime.utc(2020),

                lastDay:
                DateTime.utc(2030),

                selectedDayPredicate:(day){

                  return isSameDay(
                    selectedDay,
                    day,
                  );

                },


                onDaySelected:
                    (selected, focused){

                  setState((){

                    selectedDay = selected;

                    focusedDay = focused;

                  });

                },

              ),

            ),


            const SizedBox(height:20),


            const Text(

              "Selected Tasks",

              style: TextStyle(

                fontSize:22,

                fontWeight:FontWeight.bold,

              ),

            ),


            const SizedBox(height:10),


            Expanded(
              child: selectedTasks.isEmpty
                  ? const Center(
                child: Text(
                  "No tasks for this day",
                  style: TextStyle(fontSize: 16),
                ),
              )
                  : ListView.builder(
                itemCount: selectedTasks.length,
                itemBuilder: (context, index) {

                  final task = selectedTasks[index];

                  return Card(
                    child: ListTile(
                      leading: Icon(
                        task.completed
                            ? Icons.check_circle
                            : Icons.radio_button_unchecked,
                        color: task.completed
                            ? Colors.green
                            : Colors.grey,
                      ),
                      title: Text(task.title),
                      subtitle: Text(task.category),
                    ),
                  );

                },
              ),
            )

          ],

        ),

      ),

    );

  }

}