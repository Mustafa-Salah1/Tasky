import 'package:app_task/models/task_data.dart';
import 'package:app_task/screens/add_tasks.dart';
import 'package:app_task/widgets/task_list.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class TaskScreens extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          showModalBottomSheet(
            isScrollControlled: true,
            context: context,
            builder: (context) => SingleChildScrollView(
              child: Container(
                padding: EdgeInsets.only(
                  bottom: MediaQuery.of(context).viewInsets.bottom,
                ),
                child: AddTasks(
                  addTaskCallBack: (newTextTitel, newdiscrption) {
                    // setState(() {
                    //   tasks.add(
                    //     Task(name: newTextTitel, discrbtion: newdiscrption),
                    //   );
                    //   Navigator.pop(context);
                    // });
                  },
                ),
              ),
            ),
          );
        },
        backgroundColor: const Color.fromARGB(255, 91, 107, 255),
        child: Icon(Icons.add),
      ),
      backgroundColor: Colors.teal[500],
      body: Container(
        padding: const EdgeInsets.only(
          top: 60,
          left: 20,
          right: 20,
          bottom: 80,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.playlist_add_check, size: 60, color: Colors.white),
                SizedBox(width: 20),
                Text(
                  'ToDayDo',
                  style: TextStyle(color: Colors.white, fontSize: 40),
                ),
              ],
            ),
            Text(
              ' ${Provider.of<TaskData>(context).tasks.length} عدد المهام',
              style: TextStyle(
                color: Colors.white,
                fontSize: 18,
              ), // الي بده يحسبلي عدد المهام الي عندي
            ),
            SizedBox(height: 20),
            Expanded(
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.all(Radius.circular(20)),
                ),
                child: BuildTask(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
