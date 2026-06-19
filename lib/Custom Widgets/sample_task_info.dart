class SampleTask {
  String taskname;
  bool taskcheck;
  void checkboxtoggle(bool? c) {
    taskcheck = c!;
  }

  SampleTask({required this.taskname, this.taskcheck = false});
}
