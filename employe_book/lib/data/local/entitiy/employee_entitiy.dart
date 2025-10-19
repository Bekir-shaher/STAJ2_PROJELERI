import 'package:drift/drift.dart';

class EmployeeEntitiy extends Table {
  //1.

  IntColumn get id => integer().autoIncrement()(); //() الاخير لتوليد العمود
  TextColumn get userName =>
      text().named("user_name")(); //نسمي العمود في قاعدة البيانات
  TextColumn get firsttName => text().named("first_name")();
  TextColumn get lastName => text().named("last_name")();
  TextColumn get birthDate => text().named("lbirth_date")();
  // DateTimeColumn get birthDate => dateTime().named("last_name")();
}

//<ColumnType> get <columnName> => <dataType>().<optionalModifiers>() ;
//<نوع_العمود> get <اسم_العمود> => <نوع_البيانات>().<خصائص_اختيارية>() ;
