import 'package:flutter/material.dart';
import 'package:flutter_bmi_app/Colors.dart';
import 'package:flutter_bmi_app/features/second_screen/view/component/second_screen_widget.dart';

class SecondScreenPage extends StatelessWidget {
  const SecondScreenPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'BMI',
          style: TextStyle(
            color: AppColors.green,
            fontFamily: 'Sans',
            fontWeight: FontWeight.w900,
            fontSize: 40,
          ),
        ),
        centerTitle: true,
      ),
      body: SecondScreenWidget(),
    );
  }
}
