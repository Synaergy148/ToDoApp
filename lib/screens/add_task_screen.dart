import 'package:flutter/material.dart';
import '../models/task_model.dart';
import '../services/firestore_service.dart';
import 'package:firebase_auth/firebase_auth.dart';

class AddTaskScreen extends StatefulWidget {

  final Task? task;

  const AddTaskScreen({
    super.key,
    this.task,
});


  @override
  State<AddTaskScreen> createState()
  => _AddTaskScreenState();

}



class _AddTaskScreenState
    extends State<AddTaskScreen>{

  final firestoreService=FirestoreService();
  final titleController =
  TextEditingController();

  final descController =
  TextEditingController();

  DateTime selectedDate=DateTime.now();

  @override
  void initState() {
    super.initState();

    if(widget.task != null){

      titleController.text =
          widget.task!.title;

      descController.text =
          widget.task!.description;

      category =
          widget.task!.category;

      priority =
          widget.task!.priority;
      selectedDate=widget.task!.dueDate;
    }
  }

  String category="Study";
  String priority="High";



  @override
  Widget build(BuildContext context){

    return Scaffold(

      appBar: AppBar(
        title:const Text("Add Task"),
      ),


      body:Padding(

        padding:const EdgeInsets.all(20),

        child:Column(

          children:[


            TextField(

              controller:titleController,

              decoration:
              const InputDecoration(
                labelText:"Task Title",
              ),

            ),


            TextField(

              controller:descController,

              decoration:
              const InputDecoration(
                labelText:"Description",
              ),

            ),


            const SizedBox(height:20),


            DropdownButtonFormField(

              value:category,

              items:[
                "Study",
                "Work",
                "Personal"
              ]
                  .map(
                      (e)=>DropdownMenuItem(
                    value:e,
                    child:Text(e),
                  ))
                  .toList(),


              onChanged:(value){

                setState(() {
                  category=value!;
                });

              },

            ),


            DropdownButtonFormField(

              value:priority,

              items:[
                "High",
                "Medium",
                "Low"
              ]
                  .map(
                      (e)=>DropdownMenuItem(
                    value:e,
                    child:Text(e),
                  ))
                  .toList(),


              onChanged:(value){

                setState(() {
                  priority=value!;

                });

              },

            ),

            const SizedBox(height: 20),

            ListTile(
              leading: const Icon(Icons.calendar_today),
              title: Text(
                "${selectedDate.day}/${selectedDate.month}/${selectedDate.year}",
              ),
              trailing: const Icon(Icons.edit_calendar),
              onTap: () async {
                final pickedDate = await showDatePicker(
                  context: context,
                  initialDate: selectedDate,
                  firstDate: DateTime(2024),
                  lastDate: DateTime(2035),
                );

                if (pickedDate != null) {
                  setState(() {
                    selectedDate = pickedDate;
                  });
                }
              },
            ),
            const Spacer(),


            SizedBox(

              width:double.infinity,

              child:ElevatedButton(

                  onPressed: () async {

                    if(widget.task == null){

                      final newTask = Task(
                        title: titleController.text,
                        description: descController.text,
                        category: category,
                        priority: priority,
                        dueDate: selectedDate,
                      );


                      final user = FirebaseAuth.instance.currentUser;

                      if(user != null){

                        await firestoreService.addTask(
                          newTask,
                          user.uid,
                        );

                      }


                      Navigator.pop(
                        context,
                        newTask,
                      );

                    }

                    else{

                      widget.task!.title =
                          titleController.text;

                      widget.task!.description =
                          descController.text;

                      widget.task!.category =
                          category;

                      widget.task!.priority =
                          priority;

                      widget.task!.dueDate=selectedDate;
                      await widget.task!.save();


                      Navigator.pop(context);

                    }

                  },

                child:
                Text(
                    widget.task == null
                        ? "Add Task"
                        : "Update Task"
                )

              ),

            )

          ],

        ),

      ),

    );

  }

}