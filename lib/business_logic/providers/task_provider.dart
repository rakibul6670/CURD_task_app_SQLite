import 'package:flutter/material.dart';
import 'package:task_curd_app_sqlite/data/local_database/db_helper.dart';

class TaskProvider extends ChangeNotifier {
  //---------------- Controller ----------------
  TextEditingController titleTEController = TextEditingController();
  TextEditingController descTEController = TextEditingController();

  //---------------------- all Task List ------------
  List<Map<String, dynamic>> allTask = [];

  Future getTask({required myDB}) async {
    allTask = await myDB!.getAllTask();
    notifyListeners();
  }

  //-------------------- Add Task ----------------
  Future addTask({required myDB}) async {
    await myDB!.addTaskDB({
      DBHelper.taskTitle: titleTEController.text,
      DBHelper.taskDesc: descTEController.text,
    });
    notifyListeners();
  }

  //--------------- Edit Task -----------
  Future editTask({required myDB, required task}) async {
    await myDB!.updateTaskDB({
      DBHelper.taskTitle: titleTEController.text,
      DBHelper.taskDesc: descTEController.text,
    }, task[DBHelper.taskSNo]);
    notifyListeners();
  }

  //------------------ Delete Task ------------
  Future deleteTask({required myDB, required task}) async {
    await myDB!.deleteTaskDB(task[DBHelper.taskSNo]);
    notifyListeners();
  }

  //=================== clear controller ===============
  void clearField() {
    titleTEController.clear();
    descTEController.clear();
  }
}
