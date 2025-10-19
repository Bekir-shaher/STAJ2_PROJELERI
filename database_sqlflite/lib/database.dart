import 'package:flutter/material.dart';
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class sqldb extends ChangeNotifier {
  Database? _db;
  List<Map<String, dynamic>> notesList = [];

  //2 تهيئة اdb لمره واحده فقط
  Future<Database?> get db async {
    if (_db == null) {
      _db = await intialDb();
      return _db;
    } else {
      return _db;
    }
  }

  Future<void> loadNotes() async {
    Database? myDb = await db;
    List<Map<String, dynamic>> response = await myDb!.query('notes');
    notesList = response;
    notifyListeners();
  }

  intialDb() async {
    String databasepath =
        await getDatabasesPath(); //تحديد المسار اولا  Get the default databases location.
    String path = join(
      databasepath,
      'wael.db',
    ); //انشاء اسم للداتا  + join تجعل بين الاسن والمسار \slash
    Database mydb = await openDatabase(
      path,
      onCreate: _onCreate,
      version: 3,
      onUpgrade: _onUpgrade,
    );
    return mydb;
  }

  _onUpgrade(Database db, int oldversion, int newversion) {
    print("onUpgrade =====================================");
  }

  _onCreate(Database db, int version) async {
    await db.execute('''
  CREATE TABLE "notes" (
    "id" INTEGER  NOT NULL PRIMARY KEY  AUTOINCREMENT, 
    "note" TEXT NOT NULL
  )
 ''');
    print(" onCreate =====================================");
  }

  readData(String sql) async {
    Database? mydb = await db;
    List<Map> response = await mydb!.rawQuery(sql); //raw لاجل select
    return response;
  }

  insertData(String sql) async {
    Database? mydb = await db;
    int response = await mydb!.rawInsert(sql);
    loadNotes();
    return response;
  }

  updateData(String sql) async {
    Database? mydb = await db;
    int response = await mydb!.rawUpdate(sql);
    loadNotes();
    return response;
  }

  deleteData(String sql) async {
    Database? mydb = await db;
    int response = await mydb!.rawDelete(sql);
    loadNotes();
    return response;
  }
}

/*
'CREATE TABLE Test (
id INTEGER PRIMARY KEY,
 name TEXT,
  value INTEGER,
   num REAL)'


   ملاحظة لان اعدادات قاعده البيانات تشتغل مره واحده او تتهيئ مره واخده يعني يكون هناك جدول اول فقط عند التشغيل 
   الطريقه المثلى لاضافه جدول اخر هي التعديل او التحديث عبر onUpgrade عن طريق version 
 
 AUTOINCREMENT اخر شي سكون 
 اسم الجدول مختلف عت اسم العمود 
 "اسناء الاعمده "
 */
