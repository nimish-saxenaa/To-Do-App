import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:to_do_app/Custom Widgets/task_data.dart';

class AddTaskScreen extends StatelessWidget {
  AddTaskScreen({super.key});
  final textController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom,
      ),

      color: Color(0xff757575),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(20),
            topRight: Radius.circular(20),
          ),
          color: Colors.white,
        ),
        child: Padding(
          padding: const EdgeInsets.only(
            top: 15,
            bottom: 20,
            right: 30,
            left: 30,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                "Add Task",
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.lightBlueAccent, fontSize: 30),
              ),
              TextField(
                controller: textController,
                textAlign: TextAlign.center,
                autofocus: true,
                onChanged: (value) {
                  //Do something with the user input.

                },
                decoration: InputDecoration(
                  contentPadding: EdgeInsets.symmetric(
                    vertical: 10.0,
                    horizontal: 20.0,
                  ),

                  hintText: 'Type your Task here...',
                ),
              ),
              TextButton(
                onPressed: () {
                  Provider.of<TaskData>(context, listen: false).taskAdder(textController.text);
                  textController.clear();
                  Navigator.pop(context);
                },
                style: ButtonStyle(
                  backgroundColor: WidgetStateProperty.all(Colors.blue),
                  foregroundColor: WidgetStateProperty.all(Colors.white),
                ),
                child: Text("Add Task", style: TextStyle(color: Colors.white)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
