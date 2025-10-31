import 'dart:io';
import 'package:path/path.dart';
import 'package:path_provider/path_provider.dart';
import 'package:sqflite/sqflite.dart';

class DBHelper {
  //--------------- Singleton Pattern ---------------
  DBHelper._privateConstructor();

  static DBHelper instance = DBHelper._privateConstructor();

  //------------------ Database variable ------------------
  Database? myDB;

  //------------------ Table category (Column) data -------
  static final String tableName = "task";
  static final String taskSNo = "s_no";
  static final String taskTitle = "taskTitle";
  static final String taskDesc = "taskDesc";

  //====================== GetDB =======================
  Future<Database> getDB() async {
    //------database empty hole database open korbe -----
    return myDB ??= await openDB();
  }

  //================== OpenDB ============================
  Future<Database> openDB() async {
    Directory appDocumentDirectory = await getApplicationDocumentsDirectory();

    String appPath = join(appDocumentDirectory.path, "taskDB.db");

    return await openDatabase(
      appPath,
      version: 1,
      onCreate: (Database db, int version) {
        //----------- here we create table -----------
        db.execute(
          "create table $tableName ($taskSNo integer primary key autoincrement , $taskTitle text , $taskDesc text)",
        );
        //------- we can multiple table create ---------
      },
    );
  }

  //================= addTaskInDB ==================
  Future<bool> addTaskDB(Map<String, dynamic> addTaskMap) async {
    Database db = await getDB();

    //-------------- data add in local storage without SQL query ---------
    int insertEffected = await db.insert(tableName, addTaskMap);
    return insertEffected > 0;
  }

  //================= update Task In DB ==================
  Future<bool> updateTaskDB(Map<String, dynamic> addTaskMap, int taskId) async {
    Database db = await getDB();

    //-------------- data update in local storage without SQL query ---------
    int updateEffected = await db.update(
      tableName,
      addTaskMap,
      where: '$taskSNo = ?',
      whereArgs: [taskId],
    );
    return updateEffected > 0;
  }

  //================= Delete Task In DB ==================
  Future<bool> deleteTaskDB(int taskId) async {
    Database db = await getDB();

    //-- data delete in local storage without SQL query ---------
    int deleteEffected = await db.delete(
      tableName,
      where: '$taskSNo = ?',
      whereArgs: [taskId],
    );
    return deleteEffected > 0;
  }

  //================= get All Task from DB ==================
  Future<List<Map<String, dynamic>>> getAllTask() async {
    Database db = await getDB();

    //-- data get from local storage without SQL query ---------
    List<Map<String, dynamic>> getEffected = await db.query(tableName);
    return getEffected;
  }
}
