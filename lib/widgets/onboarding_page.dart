import 'package:flutter/material.dart';
import 'package:classwork_labs/constants/app_ui_constants.dart';
// import 'package:classwork_labs/resources/app_images.dart';
import 'package:classwork_labs/resources/app_text_styles.dart';

class OnboardingPage extends StatelessWidget {
  const OnboardingPage({super.key, required this.pageIndex});

  final int pageIndex;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Container(
          height: 454,
          width: double.infinity,
          child: Image.asset(
            AppUiConstants.onboardingPages[pageIndex].image,
            width: double.infinity,
            fit: BoxFit.cover,
            alignment: Alignment.topCenter,
          ),
        ),
        Spacer(),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0),
          child: Column(
            children: [
              Text(
                AppUiConstants.onboardingPages[pageIndex].title,
                style: AppTextStyles.purpleColor40Regular,
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 16),
              Text(
                AppUiConstants.onboardingPages[pageIndex].description,
                textAlign: TextAlign.center,
                style: AppTextStyles.blackColor20Regular,
              ),
            ],
          ),
        ),
        Spacer(),
      ],
    );
  }
}