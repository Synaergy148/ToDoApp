import 'package:flutter/material.dart';
import 'package:my_app/screens/main_screen.dart';
import 'screens/home_screen.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'models/task_model.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';
import 'screens/register_screen.dart';
import 'screens/login_screen.dart';
import 'screens/home_screen.dart';
ValueNotifier<bool> themeNotifier=ValueNotifier(false);
void main() async {

  WidgetsFlutterBinding.ensureInitialized();


  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );


  await Hive.initFlutter();

  Hive.registerAdapter(TaskAdapter());
  await Hive.deleteBoxFromDisk("tasks");
  await Hive.openBox<Task>("tasks");


  runApp(const TaskFlowApp());

}

class TaskFlowApp extends StatefulWidget {

  const TaskFlowApp({super.key});


  @override
  State<TaskFlowApp> createState()
  => _TaskFlowAppState();

}


class _TaskFlowAppState extends State<TaskFlowApp>{

  bool isDark = false;


  void changeTheme(){

    setState((){

      isDark = !isDark;

    });

  }


  @override
  Widget build(BuildContext context){

    return ValueListenableBuilder(

      valueListenable: themeNotifier,

      builder:(context, isDark, child){

        return MaterialApp(

          debugShowCheckedModeBanner:false,

          themeMode:
          isDark
              ? ThemeMode.dark
              : ThemeMode.light,


          theme: ThemeData(
            colorScheme:
            ColorScheme.fromSeed(
              seedColor: Colors.deepPurple,
            ),
            useMaterial3:true,
          ),


          darkTheme:
          ThemeData.dark(
            useMaterial3:true,
          ),

          routes: {
            '/register': (context)=>const RegisterScreen(),
            '/login': (context)=>const LoginScreen(),
          },

          home: const LoginScreen(),

        );

      },

    );

  }

}