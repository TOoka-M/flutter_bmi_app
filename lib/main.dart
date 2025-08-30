import 'package:flutter/material.dart';
import 'package:flutter_bmi_app/Colors.dart';
import 'package:flutter_bmi_app/features/first_screen/view/page/first_screen_page.dart';
import 'package:flutter_bmi_app/features/second_screen/view/page/second_screen_page.dart';

void main() {
  runApp(BMI_app());
}

// ignore: camel_case_types
class BMI_app extends StatelessWidget {
  const BMI_app({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'BMI_App',
      //initialRoute: '/',
      routes: {
        //'/':(context)=> FirstScreenPage(),
        '/second': (context) => SecondScreenPage(),
      },
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        appBarTheme: AppBarTheme(
          backgroundColor: AppColors.white3,
          foregroundColor: AppColors.green,
        ),
        scaffoldBackgroundColor: AppColors.white3,
      ),
      home: FirstScreenPage(),
    );
  }
}
