import 'package:flutter/material.dart';

class TaskTile extends StatelessWidget {
  const TaskTile({
    super.key,
    required this.taskname,
    required this.ischecked,
    required this.onChanged,
    required this.onLongPress
  });

  final bool ischecked;
  final String taskname;
  final void Function(bool?)? onChanged;
  final VoidCallback onLongPress;
  @override
  Widget build(BuildContext context) {
    return ListTile(
      onLongPress: onLongPress,
      title: Text(
        taskname,
        style: TextStyle(
          decoration: ischecked ? TextDecoration.lineThrough : null, fontSize: 20
        ),
      ),
      trailing: Transform.scale(
        scale: 1.2,
        child: Checkbox(
          activeColor: Colors.lightBlueAccent,
          value: ischecked,
          onChanged: onChanged,

        ),
      ),
    );
  }
}
