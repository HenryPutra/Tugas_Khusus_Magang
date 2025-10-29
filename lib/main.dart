import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'app/routes/app_pages.dart';

void main() {
  runApp(
    GetMaterialApp(
      title: "Application",
      initialRoute: AppPages.INITIAL, // Ini akan mengarah ke '/login'
      getPages: AppPages.routes,
      debugShowCheckedModeBanner: false,
    ),
  );
}
