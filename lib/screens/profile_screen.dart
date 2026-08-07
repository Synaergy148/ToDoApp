import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:my_app/screens/settings_screen.dart';

import '../models/task_model.dart';
import '../services/auth_service.dart';
import '../screens/login_screen.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../models/task_model.dart';

class ProfileScreen extends StatefulWidget {

  const ProfileScreen({super.key});


  @override
  State<ProfileScreen> createState()
  => _ProfileScreenState();

}
class _ProfileScreenState extends State<ProfileScreen> {
  final user=FirebaseAuth.instance.currentUser;
  final taskBox = Hive.box<Task>("tasks");
  final authService=AuthService();


  @override
  Widget build(BuildContext context) {
    final totalTasks = taskBox.length;

    final completedTasks = taskBox.values
        .where((task) => task.completed)
        .length;

    final progress = totalTasks == 0
        ? 0
        : ((completedTasks / totalTasks) * 100).round();

    return Scaffold(

      appBar: AppBar(

        title: const Text(
            "Profile",
            style: TextStyle(
              fontSize:24,
              fontWeight:FontWeight.bold,
            ),
          ),



      ),


      body: Padding(

        padding: const EdgeInsets.all(20),

        child: Column(

          children: [

            const SizedBox(height:20),


            // Profile Image

            const CircleAvatar(

              radius:50,

              backgroundColor:
              Colors.deepPurple,

              child: Icon(

                Icons.person,

                size:60,

                color:Colors.white,

              ),

            ),


            const SizedBox(height:15),


            const Text(

              "Aung Kyaw Thet",

              style: TextStyle(

                fontSize:24,

                fontWeight:FontWeight.bold,

              ),

            ),


            const SizedBox(height:5),


            Text(
              user?.email ?? "No Email",
              style: const TextStyle(
                fontSize:16,
                color: Colors.grey,
              ),
            ),

            const SizedBox(height:25),




            // Statistics Card

            Row(

              mainAxisAlignment:
              MainAxisAlignment.spaceAround,

              children: [

                _statCard(
                  "Tasks",
                  totalTasks.toString(),
                ),


                _statCard(
                  "Done",
                  completedTasks.toString(),
                ),


                _statCard(
                  "Progress",
                  "$progress%",
                ),

              ],

            ),


            const SizedBox(height:30),



            Card(

              child: ListTile(

                leading:
                const Icon(
                  Icons.settings,
                ),

                title:
                const Text(
                  "Settings",
                ),

                trailing:
                const Icon(
                  Icons.arrow_forward_ios,
                ),

                onTap: (){

                  Navigator.push(

                    context,

                    MaterialPageRoute(

                      builder:(context)=>
                      const SettingsScreen(),

                    ),

                  );

                },

              ),

            ),



            Card(

              child: ListTile(

                leading:
                const Icon(
                  Icons.logout,
                  color:Colors.red,
                ),


                title:
                const Text(
                  "Logout",
                ),


                onTap: ()async{
                  await Hive.box<Task>("tasks").clear();

                  await authService.logout();
                  Navigator.pushAndRemoveUntil(
                    context,
                    MaterialPageRoute(builder: (context)=>const LoginScreen()),
                      (route)=>false,
                  );
                },


              ),

            ),


          ],

        ),

      ),

    );

  }



  Widget _statCard(
      String title,
      String value
      ){

    return Container(

      width:90,

      padding:
      const EdgeInsets.all(12),


      decoration: BoxDecoration(

        color:
        Colors.deepPurple.shade50,

        borderRadius:
        BorderRadius.circular(15),

      ),


      child: Column(

        children: [

          Text(

            value,

            style:
            const TextStyle(

              fontSize:22,

              fontWeight:
              FontWeight.bold,

            ),

          ),


          const SizedBox(height:5),


          Text(title),

        ],

      ),

    );

  }

}