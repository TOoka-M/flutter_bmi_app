import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bmi_app/Colors.dart';
import 'package:flutter_bmi_app/features/first_screen/view/component/first_screen_button.dart';
import 'package:flutter_bmi_app/features/third_screen/model/bmi_model.dart';
import 'package:flutter_svg/svg.dart';

class ThirdScreenpage extends StatelessWidget {
  const ThirdScreenpage({
    super.key,
    required this.name,
    required this.kHeight,
    required this.weight,
    required this.gender,
    required this.birthdayDate,
  });
  final String name;
  final String kHeight;
  final String weight;
  final DateTime birthdayDate;
  final String gender;
  int calculateAge(DateTime birthDate) {
    DateTime today = DateTime.now();
    int age = today.year - birthDate.year;
    if (today.month < birthDate.month ||
        (today.month == birthDate.month && today.day < birthDate.day)) {
      age--;
    }
    return age;
  }

  Future<BmiResponse> calcualtBmi(
    String height,
    String weight, {
    String unit = 'metric',
  }) async {
    try {
      Dio dio = Dio();
      var response = await dio.get(
        'https://api.apiverve.com/v1/bmicalculator?height=$height&weight=$weight&unit=$unit',
        options: Options(
          headers: {
            'X-API-Key': '771adcf7-57f1-4e75-b96d-d2eb1d0276a9',
            "Accept": "application/json",
          },
        ),
      );
      return BmiResponse.fromJson((response.data));
    } catch (error) {
      print(error);
      rethrow;
    }
  }

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;
    return Scaffold(
      body: FutureBuilder<BmiResponse>(
        future: calcualtBmi(kHeight, weight, unit: 'metric'),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'Please Wait a moment',
                    style: TextStyle(
                      color: AppColors.purble,
                      fontSize: 19,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  SizedBox(height: height * 0.02),
                  CircularProgressIndicator(color: AppColors.purble),
                ],
              ),
            );
          }
          if (snapshot.hasError) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'Sorry, There is an error please try again',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w500,
                      color: AppColors.purble,
                    ),
                  ),
                  SizedBox(height: height * 0.02),
                  Icon(Icons.error_outline, size: 22, color: AppColors.purble),
                ],
              ),
            );
          }
          var data = snapshot.data!.data;
          return SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15.0),
              child: Column(
                children: [
                  Container(
                    padding: EdgeInsets.all(16),
                    width: width,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      color: AppColors.purble,
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            mainAxisAlignment: MainAxisAlignment.spaceAround,
                            children: [
                              Text(
                                name,
                                style: TextStyle(
                                  fontWeight: FontWeight.w700,
                                  fontSize: 22,
                                  color: AppColors.white,
                                ),
                              ),
                              Text(
                                "A ${calculateAge(birthdayDate)} years old $gender",
                                style: TextStyle(
                                  fontWeight: FontWeight.w400,
                                  fontSize: 15,
                                  color: AppColors.white,
                                ),
                              ),
                              SizedBox(height: height * 0.02),
                              Column(
                                children: [
                                  Text(
                                    data.bmi.toStringAsFixed(2),
                                    style: TextStyle(
                                      fontWeight: FontWeight.w700,
                                      fontSize: 22,
                                      color: AppColors.white,
                                    ),
                                  ),
                                  Text(
                                    'Bmi Calc',
                                    style: TextStyle(
                                      fontWeight: FontWeight.w500,
                                      fontSize: 16,
                                      color: AppColors.white,
                                    ),
                                    maxLines: 1,
                                  ),
                                ],
                              ),
                              SizedBox(height: height * 0.01),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Column(
                                    children: [
                                      Text(
                                        kHeight,
                                        style: TextStyle(
                                          fontWeight: FontWeight.w700,
                                          fontSize: 22,
                                          color: AppColors.white,
                                        ),
                                      ),
                                      Text(
                                        'Height',
                                        style: TextStyle(
                                          fontWeight: FontWeight.w500,
                                          fontSize: 15,
                                          color: AppColors.white,
                                        ),
                                      ),
                                    ],
                                  ),
                                  SizedBox(
                                    height: height * 0.05,
                                    child: VerticalDivider(
                                      color: AppColors.white,
                                    ),
                                  ),
                                  Column(
                                    children: [
                                      Text(
                                        weight,
                                        style: TextStyle(
                                          fontWeight: FontWeight.w700,
                                          fontSize: 22,
                                          color: AppColors.white,
                                        ),
                                      ),
                                      Text(
                                        'Weight',
                                        style: TextStyle(
                                          fontWeight: FontWeight.w500,
                                          fontSize: 15,
                                          color: AppColors.white,
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                        Expanded(
                          child: SvgPicture.asset(
                            'assets/Vector.svg',
                            fit: BoxFit.fitHeight,
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: height * 0.02),
                  Container(
                    padding: EdgeInsets.all(26),
                    width: width,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      color: AppColors.green,
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        Text(
                          data.risk,
                          style: TextStyle(
                            color: AppColors.white,
                            fontSize: 22,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        SizedBox(height: height * 0.01),
                        Text(
                          data.summary,
                          style: TextStyle(
                            color: AppColors.white,
                            fontSize: 15,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                        SizedBox(height: height * 0.01),
                        Text(
                          data.recommendation,
                          style: TextStyle(
                            color: AppColors.white,
                            fontSize: 15,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: height * 0.02),
                  FirstScreenButton(
                    title: 'Calculate BMI Again',
                    onTap: () {
                      Navigator.of(context).pop();
                    },
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
