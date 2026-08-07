import 'package:flutter/material.dart';
import 'package:my_app/screens/profile_screen.dart';
import '../models/task_model.dart';
import '../widgets/task_card.dart';
import 'add_task_screen.dart';
import 'package:my_app/main.dart';
import 'package:hive/hive.dart';

import 'calendar_screen.dart';


class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}


class _HomeScreenState extends State<HomeScreen> {
  final taskBox = Hive.box<Task>("tasks");
  List<Task> tasks = [];
  final TextEditingController searchController = TextEditingController();
  String searchText = "";
  String selectedCategory="All";

  void addTask(Task task)async{
        await taskBox.add(task);
    setState(() {
      tasks=taskBox.values.toList();
    });
  }
  @override
  void initState(){

    super.initState();

    loadTasks();

  }


  void loadTasks(){

    setState((){

      tasks = taskBox.values.toList();

    });

  }


  @override
  Widget build(BuildContext context) {
    final totalTasks = taskBox.length;

    final completedTasks = taskBox.values
        .where((task) => task.completed)
        .length;

    final progress = totalTasks == 0
        ? 0
        : ((completedTasks / totalTasks) * 100).round();
    final filteredTasks = tasks.where((task) {

      final matchesSearch =
      task.title.toLowerCase().contains(searchText);

      final matchesCategory =
          selectedCategory == "All" ||
              task.category == selectedCategory;

      return matchesSearch && matchesCategory;

    }).toList();

    return Scaffold(


      backgroundColor: Colors.grey.shade100,

      appBar: AppBar(
        title: const Text(
          "TaskFlow",
          style: TextStyle(
              fontWeight: FontWeight.bold
          ),
        ),

        actions: [

          IconButton(

            onPressed: (){

              themeNotifier.value =
              !themeNotifier.value;

            },

            icon: Icon(
              themeNotifier.value
                  ? Icons.light_mode
                  : Icons.dark_mode,
            ),

          )

        ],

      ),


      body: Padding(

        padding: const EdgeInsets.all(16),

        child: Column(

          crossAxisAlignment: CrossAxisAlignment.start,

          children: [Row(
            children: [


              Expanded(
                child: Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.blue,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Column(
                    children: [

                      const Icon(
                        Icons.task_alt,
                        color: Colors.white,
                      ),

                      const SizedBox(height: 8),

                      Text(
                        totalTasks.toString(),
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const Text(
                        "Tasks",
                        style: TextStyle(color: Colors.white),
                      ),

                    ],
                  ),
                ),
              ),

              const SizedBox(width: 15),

              Expanded(
                child: Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.green,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Column(
                    children: [

                      const Icon(
                        Icons.check_circle,
                        color: Colors.white,
                      ),

                      const SizedBox(height: 8),

                      Text(
                        completedTasks.toString(),
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const Text(
                        "Done",
                        style: TextStyle(color: Colors.white),
                      ),

                    ],
                  ),
                ),
              ),

            ],
          ),

            const SizedBox(height: 20),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.deepPurple,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  const Text(
                    "Today's Progress",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 12),

                  LinearProgressIndicator(
                    value: totalTasks == 0
                        ? 0
                        : completedTasks / totalTasks,
                    minHeight: 10,
                    borderRadius: BorderRadius.circular(10),
                  ),

                  const SizedBox(height: 10),

                  Text(
                    "$progress% Completed",
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                    ),
                  ),

                ],
              ),
            ),

            const SizedBox(height: 20),


            const Text(
              "My Tasks",
              style: TextStyle(
                fontSize:22,
                fontWeight:FontWeight.bold,
                color: Colors.black
              ),
            ),


            const SizedBox(height:10),
            TextField(
              controller: searchController,
              onChanged: (value) {
                setState(() {
                  searchText = value.toLowerCase();
                });
              },
              decoration: InputDecoration(
                hintText: "Search tasks...",
                prefixIcon: const Icon(Icons.search),
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                  borderSide: BorderSide.none,
                ),
              ),
            ),

            const SizedBox(height: 20),

            SizedBox(
              height: 45,
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: [

                  "All",
                  "Study",
                  "Work",
                  "Personal",

                ].map((category) {

                  return Padding(
                    padding: const EdgeInsets.only(right: 10),

                    child: ChoiceChip(

                      label: Text(category),

                      selected: selectedCategory == category,

                      onSelected: (value) {

                        setState(() {

                          selectedCategory = category;

                        });

                      },

                    ),

                  );

                }).toList(),
              ),
            ),

            const SizedBox(height: 20),

            Expanded(


                child: filteredTasks.isEmpty

                    ? Center(

                  child: Column(

                    mainAxisAlignment:
                    MainAxisAlignment.center,

                    children: [

                      const Icon(
                        Icons.assignment_outlined,
                        size: 80,
                        color: Colors.grey,
                      ),

                      const SizedBox(height:20),

                      const Text(
                        "No Tasks Yet",
                        style: TextStyle(
                          fontSize:22,
                          fontWeight:FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height:8),

                      Text(
                        "Tap + button to create your first task",
                        style: TextStyle(
                          color: Colors.grey.shade600,
                        ),
                      ),

                    ],

                  ),

                ):ListView.builder(

                  itemCount: filteredTasks.length,

                  itemBuilder:(context,index){

                  return Dismissible(

                    key: Key(filteredTasks[index].title),

                    direction: DismissDirection.endToStart,

                    background: Container(

                      alignment: Alignment.centerRight,

                      padding: const EdgeInsets.only(right:20),

                      decoration: BoxDecoration(

                        color: Colors.red,

                        borderRadius: BorderRadius.circular(15),

                      ),

                      child: const Icon(

                        Icons.delete,

                        color: Colors.white,

                      ),

                    ),


                    onDismissed: (direction) async {

                      final task = filteredTasks[index];

                      await task.delete();

                      setState(() {

                        tasks.remove(task);

                      });


                      ScaffoldMessenger.of(context).showSnackBar(

                        const SnackBar(

                          content: Text("Task deleted"),

                        ),

                      );

                    },


                    child: GestureDetector(

                      onTap: () async {

                        final updatedTask =
                        await Navigator.push(

                          context,

                          MaterialPageRoute(

                            builder: (context)=>
                                AddTaskScreen(
                                  task: filteredTasks[index],
                                ),

                          ),

                        );


                        if(updatedTask != null){

                          setState((){

                          });

                        }

                      },


                      child: TaskCard(

                        task: filteredTasks[index],

                        onChanged: (value)async{

                          setState((){

                            filteredTasks[index].completed =
                            value!;

                          });
                          await filteredTasks[index].save();

                        },

                      ),

                    ),

                  );

                },

              ),

            )


          ],

        ),

      ),


      floatingActionButton:
      FloatingActionButton(

        onPressed: () async{


          final result =
          await Navigator.push(

            context,

            MaterialPageRoute(

              builder:(context)=>
              const AddTaskScreen(),

            ),

          );


          if(result != null){

            addTask(result);

          }


        },


        child: const Icon(Icons.add),

      ),
      bottomNavigationBar: BottomNavigationBar(

        currentIndex: 0,

        onTap: (index){

          if(index == 1){

            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => const CalendarScreen(),
              ),
            );

          }


          if(index == 2){

            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => const ProfileScreen(),
              ),
            );

          }

        },


        items: const [

          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: "Home",
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.calendar_month),
            label: "Calendar",
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: "Profile",
          ),

        ],

      ),

    );

  }
  Widget _infoBox(String title, String value) {
    return Container(
      width: 120,
      padding: const EdgeInsets.symmetric(
        vertical: 12,
      ),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.15),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          Text(
            value,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            title,
            style: const TextStyle(
              color: Colors.white70,
            ),
          ),
        ],
      ),
    );
  }

}