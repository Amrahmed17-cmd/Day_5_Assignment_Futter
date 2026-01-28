import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'app_colors.dart';

class AppTextStyles {
  AppTextStyles._();

  static const String fontLato = 'Lato';
  static const String fontGrandHotel = 'GrandHotel';

  static final TextStyle blackColor20Regular = GoogleFonts.lato(
    color: AppColors.blackColor, fontSize: 20, fontWeight: FontWeight.w400,);

  static final TextStyle purpleColor40Regular = GoogleFonts.grandHotel(
    color: AppColors.purpleColor, fontSize: 40, fontWeight: FontWeight.w400,);

  static final TextStyle whiteColor16Regular = GoogleFonts.lato(
    color: AppColors.primaryColor, fontSize: 16, fontWeight: FontWeight.w400,);

  static final TextStyle BlackColor16Regular = GoogleFonts.lato(
    color: AppColors.blackColor, fontSize: 16, fontWeight: FontWeight.w400,);
}