import 'package:hive/hive.dart';

part 'task_model.g.dart';


@HiveType(typeId: 0)
class Task extends HiveObject {


  @HiveField(0)
  String title;


  @HiveField(1)
  String description;


  @HiveField(2)
  String category;


  @HiveField(3)
  String priority;


  @HiveField(4)
  bool completed;

  @HiveField(5)
  DateTime dueDate;



  Task({

    required this.title,

    required this.description,

    required this.category,

    required this.priority,
    required this.dueDate,
    this.completed = false,

  });

}