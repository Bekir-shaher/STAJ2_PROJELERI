import 'package:drift/drift.dart' as drift;
import 'package:employe_book/data/local/database/app_db.dart';
import 'package:employe_book/data/local/entitiy/employee_entitiy.dart';
import 'package:employe_book/widgets/cosum_form_field.dart';
import 'package:flutter/material.dart';

class AddEmpoyeScreen extends StatefulWidget {
  const AddEmpoyeScreen({super.key});

  @override
  State<AddEmpoyeScreen> createState() => _AddEmpoyeScreenState();
}

class _AddEmpoyeScreenState extends State<AddEmpoyeScreen> {
  late AppDb _db; //للوصول الى CRUD
  TextEditingController _userNsmeController = TextEditingController();
  TextEditingController _firstNsmeController = TextEditingController();
  TextEditingController _lastNsmeController = TextEditingController();
  TextEditingController _birthdateController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _db = AppDb();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("add employe"),
        centerTitle: true,
        actions: [
          IconButton(
            onPressed: () {
              final entity = EmployeeEntitiyCompanion(
                //لان insert يحتاج الى هذا النوع
                //يجب تغليق القيم ب drift.value عشان يفرق بينها ويبن القيم الفارغة
                userName: drift.Value(_userNsmeController.text),
                firsttName: drift.Value(_firstNsmeController.text),
                lastName: drift.Value(_lastNsmeController.text),
                birthDate: drift.Value(_birthdateController.text),
              );

              _db
                  .insertEmployee(entity)
                  .then(
                    (value) =>
                        ScaffoldMessenger.of(
                              context,
                            ) //) هو المسؤول عن عرض/إخفاء الـ و MaterialBanner المرتبطين بالـ Scaffold الحالي.
                            .showMaterialBanner(
                              //نستخدمها لعرض رسائل أو بانرات (MaterialBanner / SnackBar) فوق واجهة المستخدم
                              MaterialBanner(
                                backgroundColor: Colors.amber,
                                //ويدجت تعرض رسالة أعلى الشاشة.
                                content: Text("New Employee Inserted: $value"),
                                actions: [
                                  TextButton(
                                    onPressed: () {
                                      ScaffoldMessenger.of(
                                        context,
                                      ).hideCurrentMaterialBanner(); //اغلاق النافذه
                                    },
                                    child: Text("Close"),
                                  ),
                                ],
                              ),
                            ),
                  );

              print("calisti");
            },
            icon: Icon(Icons.save),
          ),
        ],
      ),

      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            costumFormField(
              controller: _userNsmeController,
              lableText: "User Name",
            ),
            SizedBox(height: 8),

            costumFormField(
              controller: _firstNsmeController,
              lableText: "First Name",
            ),
            SizedBox(height: 8),

            costumFormField(
              controller: _lastNsmeController,
              lableText: "Last Name",
            ),
            SizedBox(height: 8),

            costumFormField(
              controller: _birthdateController,
              lableText: "Birthdate",
            ),
            SizedBox(height: 8),
          ],
        ),
      ),
    );
  }
}

/*
هذه دالة تحصل على الـ ScaffoldMessenger المرتبط بالـ context الحالي.

نستخدمها لعرض رسائل أو بانرات (MaterialBanner / SnackBar) فوق واجهة المستخدم.

ملاحظة: ScaffoldMessenger.of(contextSnackBar 
 */
