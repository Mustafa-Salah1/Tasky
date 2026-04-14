import 'package:app_task/models/Task.dart';
import 'package:flutter/material.dart';

class TaskData extends ChangeNotifier {
  List<Task> tasks = [
    Task(name: 'is shoping', discrbtion: 'market'),
    Task(name: 'shoping', discrbtion: 'gg'),
  ];
  void addTask(String newTextTitel, String newdiscrption) {
    tasks.add(Task(name: newTextTitel, discrbtion: newdiscrption));
    notifyListeners();
  }

  void updatetask(Task task) {
    task.Changeddone();
    notifyListeners();
  }

  void deleteTask(Task task) {
    tasks.remove(task);
    notifyListeners();
  }
}
