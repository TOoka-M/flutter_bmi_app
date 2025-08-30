import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bmi_app/Colors.dart';
import 'package:flutter_bmi_app/core/validator.dart';
import 'package:flutter_bmi_app/features/first_screen/view/component/first_screen_button.dart';
import 'package:flutter_bmi_app/features/third_screen/view/page/third_screen_page.dart';
import 'package:flutter_svg/svg.dart';

class SecondScreenWidget extends StatefulWidget {
  const SecondScreenWidget({super.key});
  @override
  State<SecondScreenWidget> createState() => _SecondScreenWidgetState();
}

class _SecondScreenWidgetState extends State<SecondScreenWidget> {
  TextEditingController nameController = TextEditingController();
  TextEditingController birthdayController = TextEditingController();
  TextEditingController heightController = TextEditingController();
  TextEditingController weightController = TextEditingController();
  String? selectedGender;
  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    return SingleChildScrollView(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Text(
              'Name',
              style: TextStyle(
                fontWeight: FontWeight.w500,
                color: AppColors.black,
                fontSize: 17,
              ),
            ),
            SizedBox(height: height * 0.02),
            TextFormField(
              decoration: decore.copyWith(),
              validator: (String? nameVal) {
                return MyValidator().nameValidator(nameVal ?? '');
              },
              autovalidateMode: AutovalidateMode.onUserInteraction,
              controller: nameController,
            ),
            SizedBox(height: height * 0.02),
            Text(
              'Birthday',
              style: TextStyle(
                fontWeight: FontWeight.w500,
                color: AppColors.black,
                fontSize: 17,
              ),
            ),
            SizedBox(height: height * 0.02),
            TextFormField(
              decoration: decore.copyWith(hintText: 'year-month-day'),
              validator: (String? birthdayVal) {
                return MyValidator().birthdayValidator(birthdayVal ?? '');
              },
              autovalidateMode: AutovalidateMode.onUserInteraction,
              controller: birthdayController,
            ),
            SizedBox(height: height * 0.02),
            Text(
              'Choose Gender',
              style: TextStyle(fontSize: 17, fontWeight: FontWeight.w500),
            ),
            SizedBox(height: height * 0.01),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                GestureDetector(
                  onTap: () {
                    setState(() {
                      selectedGender = "Male";
                    });
                  },
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: selectedGender == "Male"
                            ? AppColors.black
                            : Colors.transparent,
                      ),
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        SvgPicture.asset('assets/male.svg'),
                        SizedBox(height: height * 0.01),
                        Text('Male'),
                      ],
                    ),
                  ),
                ),
                GestureDetector(
                  onTap: () {
                    setState(() {
                      selectedGender = "Female";
                    });
                  },
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: selectedGender == "Female"
                            ? AppColors.black
                            : Colors.transparent,
                      ),
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        SvgPicture.asset('assets/female.svg'),
                        SizedBox(height: height * 0.01),
                        Text('Female'),
                      ],
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: height * 0.02),
            Text(
              'Your Height(cm)',
              style: TextStyle(
                fontWeight: FontWeight.w500,
                color: AppColors.black,
                fontSize: 17,
              ),
            ),
            SizedBox(height: height * 0.02),
            TextFormField(
              decoration: decore.copyWith(
                prefixIcon: IconButton(
                  onPressed: () {
                    int value = int.tryParse(heightController.text) ?? 0;
                    if (value > 0) {
                      value--;
                    }
                    heightController.text = value.toString();
                    setState(() {});
                  },
                  icon: Icon(
                    Icons.remove,
                    color: AppColors.deepBurble,
                    size: 26,
                  ),
                ),
                suffixIcon: IconButton(
                  onPressed: () {
                    int value = int.tryParse(heightController.text) ?? 0;
                    value++;
                    heightController.text = value.toString();
                    setState(() {});
                  },
                  icon: Icon(Icons.add, color: AppColors.deepBurble, size: 26),
                ),
              ),
              controller: heightController,
              validator: (String? heightval) {
                return MyValidator().heightValidator(heightval ?? '');
              },
              autovalidateMode: AutovalidateMode.onUserInteraction,
              keyboardType: TextInputType.number,
              inputFormatters: [FilteringTextInputFormatter.digitsOnly],
              textAlign: TextAlign.center,
            ),
            SizedBox(height: height * 0.02),
            Text(
              'Your Weight(kg)',
              style: TextStyle(
                fontWeight: FontWeight.w500,
                color: AppColors.black,
                fontSize: 17,
              ),
            ),
            SizedBox(height: height * 0.02),
            TextFormField(
              decoration: decore.copyWith(
                prefixIcon: IconButton(
                  onPressed: () {
                    int value = int.tryParse(weightController.text) ?? 0;
                    if (value > 0) {
                      value--;
                    }
                    weightController.text = value.toString();
                    setState(() {});
                  },
                  icon: Icon(
                    Icons.remove,
                    color: AppColors.deepBurble,
                    size: 26,
                  ),
                ),
                suffixIcon: IconButton(
                  onPressed: () {
                    int value = int.tryParse(weightController.text) ?? 0;
                    value++;
                    weightController.text = value.toString();
                    setState(() {});
                  },
                  icon: Icon(Icons.add, color: AppColors.deepBurble, size: 26),
                ),
              ),
              controller: weightController,
              validator: (String? weightval) {
                return MyValidator().weightValidator(weightval ?? '');
              },
              autovalidateMode: AutovalidateMode.onUserInteraction,
              keyboardType: TextInputType.number,
              inputFormatters: [FilteringTextInputFormatter.digitsOnly],
              textAlign: TextAlign.center,
            ),
            SizedBox(height: height * 0.02),
            Center(
              child: FirstScreenButton(
                onTap: () {
                  DateTime birthDate =
                      DateTime.tryParse(birthdayController.text) ??
                      DateTime.now();
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (context) => ThirdScreenpage(
                        name: nameController.text,
                        kHeight: heightController.text,
                        weight: weightController.text,
                        birthdayDate: birthDate,
                        gender: selectedGender ?? 'Male',
                      ),
                    ),
                  );
                },
                title: 'Calculate BMI',
              ),
            ),
          ],
        ),
      ),
    );
  }

  //decoration for textformfields
  InputDecoration decore = InputDecoration(
    fillColor: AppColors.purble2,
    filled: true,
    enabledBorder: OutlineInputBorder(
      borderSide: BorderSide.none,
      borderRadius: BorderRadius.circular(10),
    ),
    focusedBorder: OutlineInputBorder(
      borderSide: BorderSide(width: 2, color: AppColors.blue),
      borderRadius: BorderRadius.circular(10),
    ),
    errorBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(10),
      borderSide: BorderSide(width: 2, color: AppColors.red),
    ),
  );
}
