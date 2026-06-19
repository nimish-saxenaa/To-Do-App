import 'package:flutter/foundation.dart';
import 'sample_task_info.dart';

class TaskData extends ChangeNotifier {
  List<SampleTask> tasks = [
    SampleTask(taskname: "Buy Phone", taskcheck: true),
    SampleTask(taskname: "Buy Laptop", taskcheck: false),
    SampleTask(taskname: "Buy Headphone", taskcheck: false),
  ];

  int get taskLen {
    return tasks.length;
  }

  void taskAdder(String text){
    tasks.add(SampleTask(taskname: text));
    notifyListeners();
  }

  void toggle(SampleTask? task, bool? c){
    task?.checkboxtoggle(c!);
    notifyListeners();
  }

  void taskDelete(SampleTask? task){
    tasks.remove(task);
    notifyListeners();
  }
}
