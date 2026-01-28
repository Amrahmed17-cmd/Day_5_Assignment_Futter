import 'package:flutter/material.dart';
import 'package:classwork_labs/constants/app_ui_constants.dart';
import 'package:classwork_labs/widgets/onboarding_page.dart';
import 'package:classwork_labs/widgets/page_footer.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  int pageIndex = 0;
  final PageController _pageController = PageController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: PageView.builder(
                controller: _pageController,
                onPageChanged: (index) {
                  setState(() {
                    pageIndex = index;
                  });
                },
                itemCount: AppUiConstants.onboardingPages.length,
                itemBuilder: (context, index) {
                  return OnboardingPage(pageIndex: index);
                },
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(24.0, 0, 24.0, 24.0),
              child: PageFooter(
                pageIndex: pageIndex,
                onNextPressed: () {
                  if (pageIndex == AppUiConstants.onboardingPages.length - 1) {
                    //navigate to home
                  } else {
                    _pageController.nextPage(
                      duration: Duration(milliseconds: 300),
                      curve: Curves.easeInOut,
                    );
                  }
                },
                onSkipPressed: () {
                  _pageController.animateToPage(
                    2, // Jump to third screen (index 2)
                    duration: Duration(milliseconds: 300),
                    curve: Curves.easeInOut,
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}