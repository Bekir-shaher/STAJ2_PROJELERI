import 'dart:io'; //import file
import 'package:drift/native.dart';
import 'package:employe_book/data/local/entitiy/employee_entitiy.dart';
import 'package:path/path.dart' as path; //import join
import 'package:drift/drift.dart'; //استيراد lazeyDatabase
import 'package:path_provider/path_provider.dart'; // استيراد getApplicationDocumentsDirectory(
part 'app_db.g.dart';

LazyDatabase _openConnection() {
  return LazyDatabase(() async {
    //1. get file location
    final dbFolder = await getApplicationDocumentsDirectory();
    //2.full location file
    final file = File(path.join(dbFolder.path, 'employee.sqlite'));
    //3. انشاء اتصال sqldrifit على هذا الملف
    return NativeDatabase(file);
  });
}

//4. تحديد جدول قاعدة اليبانات في drift
@DriftDatabase(tables: [EmployeeEntitiy]) //table as list Type
//5. توليد ملف _$ وربطه في drift
class AppDb extends _$AppDb {
  AppDb() : super(_openConnection());

  //6. اصدار نسخة قاعدة اليبانات
  int get schemaVersion => 1;

  //8. CRUD Methodes
  Future<List<EmployeeEntitiyData>> getEmployees() async {
    //list لانها تعرض قائمة من الموظفين
    return await select(
      employeeEntitiy,
    ).get(); //select is quary / get يرجع جميع الصفوف
  }

  Future<EmployeeEntitiyData> getEmployee(int id) async {
    //واحد فقط
    return await (select(employeeEntitiy)..where((tbl) => tbl.id.equals(id)))
        .getSingle(); //equals onemli ...تستخدم لاستدعاء عدة عمليات على نفس الكائن بدون تكرار اسمه.
  }

  Future<bool> updateEmployee(
    //bool تحدث او لا
    EmployeeEntitiyCompanion entitiy, //EmployeeEntitiyCompanion الرفيق الخاص
  ) async {
    //لكائن الذي يحتوي على البيانات الجديدة. UpdateCompanion
    return await update(employeeEntitiy).replace(entitiy);
  }

  Future<int> insertEmployee(EmployeeEntitiyCompanion entitiy) async {
    //int كم عدد من الاضافه
    return await into(employeeEntitiy).insert(entitiy);
  }

  Future<int> deleteEmployee(int id) async {
    return await (delete(employeeEntitiy)..where((tbl) => tbl.id.equals(id)))
        .go(); // ينفذ عملية الحذف ويرجع عدد الصفوف التي تم حذفها.
  }
}

//7. التوليد flutter pub run build_runner build --delete-conflicting-outputs
