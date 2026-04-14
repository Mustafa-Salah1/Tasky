import 'package:app_task/models/task_data.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class AddTasks extends StatelessWidget {
  final Function addTaskCallBack;

  AddTasks({super.key, required this.addTaskCallBack});

  @override
  Widget build(BuildContext context) {
    String? newTextTitel;
    String? newdiscrption;
    return Container(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            'اضافة مهمة جديدة',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Colors.indigo[700],
            ),
          ),
          TextField(
            textDirection: TextDirection.rtl,
            decoration: InputDecoration(labelText: 'عنوان المهمة'),
            onChanged: (newText) {
              newTextTitel = newText;
            },
          ),
          TextField(
            textDirection: TextDirection.rtl,
            decoration: InputDecoration(labelText: 'وصف المهمة'),
            onChanged: (newdisc) {
              newdiscrption = newdisc;
            },
          ),
          SizedBox(height: 20),
          ElevatedButton(
            onPressed: () {
              Provider.of<TaskData>(
                context,
                listen: false,
              ).addTask(newTextTitel!, newdiscrption!);
              Navigator.pop(context);
            },
            child: Text('اضافة'),
            style: TextButton.styleFrom(
              backgroundColor: Colors.indigo[700],
              foregroundColor: Colors.white,
            ),
          ),
        ],
      ),
    );
  }
}
