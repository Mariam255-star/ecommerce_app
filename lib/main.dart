import 'package:ecommerce_app/core/utils/colors.dart';
import 'package:ecommerce_app/features/splash/splash_screen.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
   return MaterialApp(
    debugShowCheckedModeBanner: false,
    theme: ThemeData(
      scaffoldBackgroundColor: AppColor.whitecolor,
      appBarTheme: AppBarTheme(
        backgroundColor: AppColor.whitecolor,
        centerTitle: true,
      )
    ),
    home: SplashScreen(),
   );
 }
}