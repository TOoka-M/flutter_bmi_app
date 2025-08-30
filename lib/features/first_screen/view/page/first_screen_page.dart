import 'package:flutter/material.dart';
import 'package:flutter_bmi_app/features/first_screen/view/component/first_screen_widget.dart';

class FirstScreenPage extends StatefulWidget {
  const FirstScreenPage({super.key});

  @override
  State<FirstScreenPage> createState() => _FirstScreenPageState();
}

class _FirstScreenPageState extends State<FirstScreenPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(body: FirstScreenWidget());
  }
}
