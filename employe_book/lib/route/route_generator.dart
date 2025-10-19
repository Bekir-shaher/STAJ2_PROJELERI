import 'package:employe_book/screen/add_employe_screen.dart';
import 'package:employe_book/screen/home_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

class RouteGenerator {
  static Route<dynamic> generateRoutes(RouteSettings settings) {//RouteSettings حتى نستخدم اسماء routes 
    switch (settings.name) {
      case '/':
        return MaterialPageRoute(builder: (_) => HomeScreen());
      case '/add_employe':
        return MaterialPageRoute(builder: (_) => AddEmpoyeScreen());
      default:
        return _errorRoute();
    }
  }

  static Route<dynamic> _errorRoute() {
    return MaterialPageRoute(
      builder: (_) {
        return Scaffold(
          appBar: AppBar(title: const Text("No Route"), centerTitle: true),
          body: const Center(
            child: Text(
              "Sorry no route we found",
              style: TextStyle(fontSize: 16, color: Colors.red),
            ),
          ),
        );
      },
    );
  }
}


/*
MaterialPageRoute → هو نوع من الصفحات في Flutter يوفر انتقالات بأسلوب Material Design.
 */