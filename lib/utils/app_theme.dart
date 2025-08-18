import 'package:flutter/material.dart';
import 'package:news_app/utils/app_colors.dart';
import 'package:news_app/utils/app_styles.dart';

class AppTheme{
  static  ThemeData lightMode=ThemeData(
    primaryColor: AppColors.whiteColor,
    cardColor: AppColors.blackColor,
    scaffoldBackgroundColor: AppColors.whiteColor,
    appBarTheme: AppBarTheme(
      backgroundColor: AppColors.whiteColor,
      centerTitle: true,
      iconTheme: IconThemeData(
        color: AppColors.blackColor
      )
    ),
      textTheme: TextTheme(
        bodyLarge:AppStyles.medium14white ,
      labelLarge:AppStyles.bold16black,
      labelSmall: AppStyles.medium12Grey,
      labelMedium:  AppStyles.medium14Black,
      headlineMedium: AppStyles.medium24Black,
      headlineLarge: AppStyles.medium20Black,
  ),
  );

  static  ThemeData darkMode=ThemeData(
      primaryColor: AppColors.blackColor,
    cardColor: AppColors.whiteColor,
      scaffoldBackgroundColor: AppColors.blackColor,
      appBarTheme: AppBarTheme(
          backgroundColor: AppColors.blackColor,
          centerTitle: true,
          iconTheme: IconThemeData(
              color: AppColors.whiteColor
          )
      ),
    textTheme: TextTheme(
      bodyLarge:AppStyles.medium14Black,
      labelLarge:AppStyles.bold16white,
      labelSmall: AppStyles.medium14white,
      labelMedium:  AppStyles.medium12Grey,
      headlineMedium: AppStyles.medium24White,
      headlineLarge: AppStyles.medium20White,
    ),
  );
}