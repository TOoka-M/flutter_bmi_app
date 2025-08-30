import 'package:flutter/material.dart';
import 'package:flutter_bmi_app/Colors.dart';

class FirstScreenButton extends StatelessWidget {
  const FirstScreenButton({super.key, required this.title, this.onTap});
  final Function()? onTap;
  final String title;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 10),
        child: Container(
          width: 332,
          height: 45,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            color: AppColors.deepBurble,
          ),
          child: Center(
            child: Text(
              title,
              style: TextStyle(
                fontWeight: FontWeight.w600,
                fontSize: 18,
                color: AppColors.white,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
