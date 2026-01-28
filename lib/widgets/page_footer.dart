import 'package:flutter/material.dart';
import 'package:classwork_labs/resources/app_colors.dart';
import 'package:classwork_labs/resources/app_text_styles.dart';
import '../constants/app_ui_constants.dart';

class PageFooter extends StatelessWidget {
  const PageFooter({
    super.key,
    required this.pageIndex,
    required this.onNextPressed,
    required this.onSkipPressed,
  });

  final int pageIndex;
  final VoidCallback onNextPressed;
  final VoidCallback onSkipPressed;

  @override
  Widget build(BuildContext context) {
    final isLastPage = pageIndex == AppUiConstants.onboardingPages.length - 1;
    
    if (isLastPage) {
      return SizedBox(
        width: double.infinity,
        child: ElevatedButton(
          onPressed: onNextPressed,
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.purpleColor,
            foregroundColor: Colors.white,
            padding: EdgeInsets.symmetric(horizontal: 32, vertical: 16),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(30),
            ),
            elevation: 0,
          ),
          child: Text(
            'Get Started',
            style: AppTextStyles.BlackColor16Regular.copyWith(
              color: Colors.white,
              fontSize: 18,
            ),
          ),
        ),
      );
    }
    
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        TextButton(
          onPressed: onSkipPressed,
          style: TextButton.styleFrom(
            padding: EdgeInsets.zero,
            minimumSize: Size(40, 40),
          ),
          child: Text(
            'Skip',
            style: AppTextStyles.BlackColor16Regular.copyWith(
              color: AppColors.blackColor,
            ),
          ),
        ),
        Row(
          mainAxisSize: MainAxisSize.min,
          children: AppUiConstants.onboardingPages
              .asMap()
              .entries
              .map(
                (entry) => Padding(
                  padding: EdgeInsets.only(
                    right: entry.key < AppUiConstants.onboardingPages.length - 1 ? 8.0 : 0,
                  ),
                  child: Container(
                    width: 10,
                    height: 10,
                    decoration: BoxDecoration(
                      color: pageIndex == entry.key
                          ? AppColors.purpleColor
                          : Colors.transparent,
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: pageIndex == entry.key
                            ? AppColors.purpleColor
                            : AppColors.purpleColor.withOpacity(0.3),
                        width: 2,
                      ),
                    ),
                  ),
                ),
              )
              .toList(),
        ),
        TextButton(
          onPressed: onNextPressed,
          style: TextButton.styleFrom(
            padding: EdgeInsets.zero,
            minimumSize: Size(40, 40),
          ),
          child: Text(
            'Next',
            style: AppTextStyles.BlackColor16Regular.copyWith(
              color: AppColors.blackColor,
            ),
          ),
        ),
      ],
    );
  }
}