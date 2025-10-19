import 'dart:ffi';

import 'package:database_sqlflite/database.dart';
import 'package:database_sqlflite/screens/page2.dart';
import 'package:flutter/material.dart';

class Page1 extends StatefulWidget {
  const Page1({super.key});

  @override
  State<Page1> createState() => _Page1State();
}

class _Page1State extends State<Page1> {
  sqldb db = sqldb();
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: null,
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Flexible(
                flex: 10,
                child: TextButton(
                  onPressed: () async {
                    int response = await db.insertData(
                      "INSERT INTO 'notes' ('note') VALUES ('note one') ",
                    );
                    print(response);
                  },
                  child: Text("inser data"),
                ),
              ),
              SizedBox(height: 10),
              Flexible(
                flex: 10,
                child: TextButton(
                  onPressed: () async {
                    List<Map> response = await db.readData(
                      "SELECT * FROM 'notes'",
                    );
                    print(response);
                  },
                  child: Text("get data"),
                ),
              ),
              SizedBox(height: 10),
              Flexible(
                flex: 10,
                child: Container(
                  margin: EdgeInsets.all(35),
                  child: Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Flexible(
                          flex: 10,
                          child: ListView.builder(
                            itemCount: db.notesList.length,
                            itemBuilder: (context, index) {
                              var note = db.notesList[index];
                              print(note);
                              return ListTile(
                                title: Text(
                                  note.toString(),
                                  style: TextStyle(
                                    fontSize: 15,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              );
                            },
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
