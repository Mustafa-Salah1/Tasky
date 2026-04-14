import 'package:flutter/material.dart';

class TileWidgtes extends StatelessWidget {
  final bool isChecked;
  final String taskTitle;
  final String discription;
  final void Function(bool?) checkboxChange;
  final void Function() ListTileDelete;
  TileWidgtes({
    required this.isChecked,
    required this.taskTitle,
    required this.discription,
    required this.checkboxChange,
    required this.ListTileDelete,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: Text(
        taskTitle,
        style: TextStyle(
          decoration: isChecked ? TextDecoration.lineThrough : null,
        ),
      ),
      subtitle: Text(
        discription,
        style: TextStyle(
          decoration: isChecked ? TextDecoration.lineThrough : null,
        ),
      ),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Checkbox(
            activeColor: Colors.indigo[700],
            value: isChecked,
            onChanged: checkboxChange,
          ),
          IconButton(
            icon: Icon(Icons.delete, color: Colors.blueAccent),
            onPressed: () {
              ListTileDelete();
            },
          ),
        ],
      ),
      onLongPress: ListTileDelete,
    );
  }
}
