import 'package:flutter/material.dart';
import 'one_task_tile.dart';
import 'package:provider/provider.dart';
import 'package:to_do_app/Custom Widgets/task_data.dart';

class TaskTiles extends StatelessWidget {
  const TaskTiles({super.key});
  @override
  Widget build(BuildContext context) {
    return Consumer<TaskData>(
      builder: (context, taskData, child) {
        return ListView.builder(
          itemBuilder: (context, index) {
            final thisTaskTile = taskData.tasks[index];
            return TaskTile(
              taskname: thisTaskTile.taskname,
              ischecked: thisTaskTile.taskcheck,
              onChanged: (newValue) {
                taskData.toggle(thisTaskTile, newValue);
              },
              onLongPress: () {
                taskData.taskDelete(thisTaskTile);
              },
            );
          },
          itemCount: taskData.taskLen,
        );
      },
    );
  }
}
