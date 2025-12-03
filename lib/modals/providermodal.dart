import 'package:flutter/material.dart';
import 'package:flutter_application_2/modals/taskmodal.dart';

class Providermodal extends ChangeNotifier{
  List<Taskmodal> tasklists = [
      Taskmodal(taskname: 'Buy milk', ),
   

    ];
    int get itemcount{
      return tasklists.length;
    }
    void updatetask(Taskmodal task){
      task.toggledone();
      notifyListeners();
    }
   

     void addtask(String newtasks){
    final tasks=Taskmodal(taskname: newtasks);
    tasklists.add(tasks);
    notifyListeners();

  }
  void deletetask(Taskmodal task){
    tasklists.remove(task);
    notifyListeners();

  }
}