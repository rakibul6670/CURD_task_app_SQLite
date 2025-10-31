import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:task_curd_app_sqlite/business_logic/providers/task_provider.dart';
import 'package:task_curd_app_sqlite/data/local_database/db_helper.dart';

Future showTaskBottomSheet({
  Map<String, dynamic>? task,
  required DBHelper myDB,
  required context,
  required bool isUpdate,
}) {
  return showModalBottomSheet(
    context: context,
    isDismissible: false,
    isScrollControlled: true,

    builder: (context) {
      return SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.only(
            left: 15,
            right: 15,
            top: 20,
            bottom: MediaQuery.of(context).viewInsets.bottom + 20,
          ),
          child: Consumer<TaskProvider>(
            builder: (context, provider, child) {
              return Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  //================ Title ===================
                  Text(
                    isUpdate ? "Update Task" : "Add Task ",
                    style: TextStyle(fontWeight: FontWeight.w600, fontSize: 18),
                  ),
                  SizedBox(height: 20),
                  //==================== Title FormField =============
                  TextFormField(
                    controller: provider.titleTEController,
                    decoration: InputDecoration(hintText: "Enter task title"),
                  ),

                  //==================== Description FormField =============
                  SizedBox(height: 15),

                  TextFormField(
                    controller: provider.descTEController,
                    decoration: InputDecoration(
                      hintText: "Enter task description",
                    ),
                  ),

                  SizedBox(height: 15),
                  //================== Add or Update Button ==============
                  Row(
                    children: [
                      //============ Update ============
                      Expanded(
                        child: SizedBox(
                          height: 50,
                          child: OutlinedButton(
                            onPressed: () async {
                              if (isUpdate) {
                                //-------- update function called here ------
                                await provider.editTask(myDB: myDB, task: task);
                              } else {
                                //-------------- add funtion called here -------
                                await provider.addTask(myDB: myDB);
                              }
                              //------------ data get (update all list )-------
                              await provider.getTask(myDB: myDB);
                              //--------- clear form field -------
                              provider.clearField();
                              //---------- close botton sheet -------
                              Navigator.pop(context);
                            },
                            child: Text(isUpdate ? "Update" : "Add"),
                          ),
                        ),
                      ),

                      SizedBox(width: 15),
                      //============ Cancel ============
                      Expanded(
                        child: SizedBox(
                          height: 50,
                          child: OutlinedButton(
                            onPressed: () => Navigator.pop(context),
                            child: Text("Cancel"),
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 15),
                ],
              );
            },
          ),
        ),
      );
    },
  );
}
