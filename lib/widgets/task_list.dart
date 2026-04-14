import 'package:app_task/models/task_data.dart';
import 'package:app_task/widgets/tile_list.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class BuildTask extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Consumer<TaskData>(
      builder: (context, taskdata, child) {
        return ListView.builder(
          itemCount: taskdata.tasks.length,
          itemBuilder: (context, index) {
            return TileWidgtes(
              isChecked: taskdata.tasks[index].isDone,
              taskTitle: taskdata.tasks[index].name,
              discription: taskdata.tasks[index].discrbtion,
              checkboxChange: (newvalue) {
                taskdata.updatetask(taskdata.tasks[index]);
              },
              ListTileDelete: () {
                taskdata.deleteTask(taskdata.tasks[index]);
              },

              
            );
          },
        );
      },
    );
  }
}
