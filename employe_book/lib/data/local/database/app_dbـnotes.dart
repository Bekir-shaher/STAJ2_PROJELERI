// import 'dart:io'; //لاستعمال File في تحديد مكان حفظ قاعدة البيانات في الجهاز
// import 'package:drift/drift.dart';
// import 'package:drift/native.dart'; //لإنشاء وإدارة قاعدة بيانات SQLite عبر Drift.
// import 'package:employe_book/data/local/entitiy/employee_entitiy.dart';
// import 'package:path_provider/path_provider.dart'; // للحصول على مسار حفظ ملف قاعدة البيانات في الجهاز.
// import 'package:path/path.dart' as path; // لدمج المسارات (join).
// import 'package:employe_book/data/local/entitiy/employee_entitiy.dart';

// //اسم الكلاس . توليد 
// part 'app_db.g.dart'; // يربط ملفك بالكود الذي سيولّده Drift تلقائيًا.
// //flutter pub run build_runner build --delete-conflicting-outputs

// LazyDatabase _openConnection_notes() {
//   return LazyDatabase(() async {
//     // يؤجّل فتح قاعدة البيانات حتى يتم استخدامها، ويحدد مكان حفظ ملفها (employee.sqlite).
//     final dbFolder =
//         await getApplicationDocumentsDirectory(); // يحضر مجلد التخزين المخصص للتطبيق. لكل من ios android
//     final file = File(
//       path.join(dbFolder.path, 'employee.sqlite'),
//     ); // ينشئ المسار الكامل لملف قاعدة البيانات مع slash/
//     return NativeDatabase(file); // ينشئ اتصال SQLite على هذا الملف.
//   });
// }

// @DriftDatabase(
//   tables: [EmployeeEntitiy],
// ) // يحدد الجداول التي ستشملها قاعدة البيانات، هنا جدول Employee.
// /*
// _$AppDb → هذا كلاس يتم إنشاؤه تلقائيًا عند تشغيل 
// build_runner، ويحتوي على كل أكواد CRUD الجاهزة.
//  */
// class AppDb_notes extends _$AppDb_notes {
//   AppDb_notes()
//     : super(
//         _openConnection_notes(),
//       ); // عند إنشاء AppDb، يتصل مباشرة بقاعدة البيانات.
//   @override
//   int get schemaVersion => 1; //رقم نسخة مخطط قاعدة البيانات، إذا غيّرته Drift يعرف أن هناك تعديل في الجداول ويشغّل الترقية (Migration).
// }


// /*
// هذا الملف هو طبقة الوصول لقاعدة البيانات (Database Access Layer).

// يحدد مكان تخزين قاعدة البيانات في الجهاز.

// يربط الجداول (Employee).

// يتحكم في نسخة المخطط (schemaVersion).

// يجهز الاتصال لكي تستعمله في أي مكان في التطبيق.


//  */