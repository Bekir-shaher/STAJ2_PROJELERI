import 'package:employe_book/route/route_generator.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(
    MaterialApp(
      initialRoute: '/', //يحدد المسار الافتراضي عند تشغيل التطبيق.
      onGenerateRoute: RouteGenerator
          .generateRoutes, // يربط نظام التوجيه بـ RouteGenerator.generateRoute
    ),
  );
}
//هذه تستخدم فقط main and material app