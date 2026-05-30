import 'package:flutter/material.dart';

import 'package:get/get.dart';

import 'app/routes/app_pages.dart';
import 'app/constant/app_color.dart';

void main() {
  runApp(
    GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Wirawrr",
      initialRoute: AppPages.INITIAL,
      getPages: AppPages.routes,
      theme: ThemeData(
        scaffoldBackgroundColor: AppColor.primaryWhite,
        primaryColor: AppColor.primaryYellow,
        colorScheme: const ColorScheme.light(
          primary: AppColor.primaryYellow,
          secondary: AppColor.primaryYellow,
        ),
      ),
    ),
  );
}
