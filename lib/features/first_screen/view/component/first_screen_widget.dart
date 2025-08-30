import 'package:flutter/material.dart';
import 'package:flutter_bmi_app/Colors.dart';
import 'package:flutter_bmi_app/features/first_screen/view/component/first_screen_button.dart';
import 'package:flutter_svg/svg.dart';

class FirstScreenWidget extends StatefulWidget {
  const FirstScreenWidget({super.key});

  @override
  State<FirstScreenWidget> createState() => _FirstScreenWidgetState();
}

class _FirstScreenWidgetState extends State<FirstScreenWidget> {
  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.center,
      fit: StackFit.expand,
      children: [
        Positioned(
          bottom: 0,
          child: Container(
            width: MediaQuery.of(context).size.width,
            height: MediaQuery.of(context).size.height * 0.5,
            decoration: BoxDecoration(
              color: AppColors.purble,
              borderRadius: BorderRadius.circular(25),
            ),
            child: Center(
              child: Column(
                children: [
                  SizedBox(height: MediaQuery.of(context).size.height * 0.08),
                  Text(
                    'Know Your Body Better ,Get Your BMI Score in Less Than a Minute!',
                    style: TextStyle(
                      fontWeight: FontWeight.w700,
                      fontSize: 24,
                      color: AppColors.white,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: MediaQuery.of(context).size.height * 0.05),
                  Text(
                    'It takes just 30 seconds – and your health is worth it!',
                    style: TextStyle(color: AppColors.white2),
                  ),
                  SizedBox(height: MediaQuery.of(context).size.height * 0.05),
                  Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: MediaQuery.of(context).size.width * 0.05,
                    ),
                    child: Divider(color: AppColors.white2, height: 0),
                  ),
                  SizedBox(height: MediaQuery.of(context).size.height * 0.03),
                  FirstScreenButton(
                    onTap: () {
                      Navigator.pushNamed(context, '/second');
                    },
                    title: 'Get Started',
                  ),
                ],
              ),
            ),
          ),
        ),
        Positioned(
          right: MediaQuery.of(context).size.height * 0.23,
          top: MediaQuery.of(context).size.width * 0.10,
          bottom: MediaQuery.of(context).size.height * 0.64,
          child: SvgPicture.asset('assets/balance.svg'),
        ),
        Positioned(
          right: MediaQuery.of(context).size.height * 0.14,
          top: MediaQuery.of(context).size.height * 0.23,
          child: SvgPicture.asset('assets/food.svg'),
        ),
        Positioned(
          right: MediaQuery.of(context).size.width * 0.60,
          top: MediaQuery.of(context).size.height * 0.15,
          child: SvgPicture.asset('assets/Group (3).svg'),
        ),
      ],
    );
  }
}
