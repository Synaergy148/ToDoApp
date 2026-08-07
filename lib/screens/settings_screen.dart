import 'package:flutter/material.dart';

class SettingsScreen extends StatelessWidget {

  const SettingsScreen({super.key});


  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: const Text("Settings"),
      ),


      body: Column(

        children: [

          ListTile(
            leading: const Icon(Icons.dark_mode),
            title: const Text("Dark Mode"),
            trailing: Switch(
              value: false,
              onChanged: (value){

              },
            ),
          ),


          ListTile(
            leading: const Icon(Icons.notifications),
            title: const Text("Notifications"),
            onTap: (){},
          ),


          ListTile(
            leading: const Icon(Icons.info),
            title: const Text("About App"),
            onTap: (){},
          ),

        ],

      ),

    );

  }

}