import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:task_curd_app_sqlite/business_logic/providers/task_provider.dart';
import 'package:task_curd_app_sqlite/data/local_database/db_helper.dart';
import 'package:task_curd_app_sqlite/presentation/botton_sheets/task_bottom_sheet.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  DBHelper? myDB;

  //---------- init state-----------
  @override
  void initState() {
    super.initState();
    myDB = DBHelper.instance;
    Future.microtask(() {
      (context).read<TaskProvider>().getTask(myDB: myDB);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      //=========================== AppBar Section =================
      appBar: AppBar(
        title: Text(
          "Task Management App",
          style: TextStyle(fontWeight: FontWeight.w600, fontSize: 18),
        ),
        centerTitle: true,
        backgroundColor: Colors.blue,
      ),

      //============================== Body Section ==================
      body: SafeArea(
        child: Consumer<TaskProvider>(
          builder: (context, provider, child) {
            if (provider.allTask.isEmpty) {
              return Center(
                child: Text(
                  "No Task Found !",
                  style: TextStyle(fontWeight: FontWeight.w600, fontSize: 18),
                ),
              );
            }
            return SizedBox(
              height: double.infinity,
              child: Padding(
                padding: EdgeInsets.all(10.0),
                child: ListView.builder(
                  itemCount: provider.allTask.length,
                  itemBuilder: (context, index) {
                    final task = provider.allTask[index];
                    return Card(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 20,
                          vertical: 10,
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            //---------------- title and description -----------
                            Expanded(
                              flex: 6,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  //-------------- task title--------
                                  Text(
                                    task[DBHelper.taskTitle],
                                    overflow: TextOverflow.ellipsis,
                                    maxLines: 2,
                                    style: TextStyle(
                                      fontWeight: FontWeight.w600,
                                      fontSize: 18,
                                    ),
                                  ),

                                  //-------------- Task Description --------
                                  Text(
                                    task[DBHelper.taskDesc],
                                    overflow: TextOverflow.ellipsis,
                                    maxLines: 7,
                                    style: TextStyle(
                                      fontWeight: FontWeight.w400,
                                      fontSize: 16,
                                      color: Colors.black54,
                                    ),
                                  ),
                                ],
                              ),
                            ),

                            //----------------- Edit Icon button --------------
                            Expanded(
                              flex: 2,
                              child: GestureDetector(
                                onTap: () {
                                  showTaskBottomSheet(
                                    myDB: myDB!,
                                    context: context,
                                    isUpdate: true,
                                    task: task,
                                  );
                                  //----------- old value show ---------
                                  provider.titleTEController.text =
                                      task![DBHelper.taskTitle];

                                  provider.descTEController.text =
                                      task[DBHelper.taskDesc];
                                },
                                child: Icon(Icons.edit, color: Colors.black54),
                              ),
                            ),

                            //----------------- Delete Icon button --------------
                            Expanded(
                              flex: 2,
                              child: GestureDetector(
                                onTap: () async {
                                  await provider.deleteTask(
                                    myDB: myDB,
                                    task: task,
                                  );
                                  provider.getTask(myDB: myDB);
                                  debugPrint("DELETE: \n Clicked \n");
                                },
                                child: Icon(Icons.delete, color: Colors.red),
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
            );
          },
        ),
      ),

      //========================== Floating Action Button ==============
      floatingActionButton: FloatingActionButton(
        onPressed: () =>
            showTaskBottomSheet(myDB: myDB!, context: context, isUpdate: false),
        backgroundColor: Colors.blue,
        child: Icon(Icons.add, color: Colors.white),
      ),
    );
  }
}
