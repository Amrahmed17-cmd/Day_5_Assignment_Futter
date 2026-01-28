import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:classwork_labs/resources/app_colors.dart';
import 'package:classwork_labs/onboarding_screen.dart';


class OnboardingApp extends StatelessWidget{
  const OnboardingApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        scaffoldBackgroundColor: AppColors.primaryColor,
        textTheme: GoogleFonts.latoTextTheme(),
      ),
      home: const OnboardingScreen(),
    );
  }
}