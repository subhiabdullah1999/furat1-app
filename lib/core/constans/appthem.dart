
import 'package:flutter/material.dart';
import 'package:furat1/core/constans/appColors.dart';

ThemeData themArabic = ThemeData(
    primarySwatch: Colors.blue,
    textTheme: const TextTheme(
      titleLarge: TextStyle(
          fontSize: 16,
          fontFamily: "Cairo",
          color: AppColors.blackColor,
          fontWeight: FontWeight.w600),
      bodyMedium: TextStyle(
        color: AppColors.blackColor,
        fontSize: 16,
        height: 1.3,
        fontFamily: "Cairo",
        fontWeight: FontWeight.w400
      ),
    ));

ThemeData themEnglish = ThemeData(
    primarySwatch: Colors.blue,
    textTheme: const TextTheme(
      titleLarge: TextStyle(
          fontSize: 16,
          fontFamily: "playFireDisplay",
          color: AppColors.blackColor,
          fontWeight: FontWeight.w600),
      bodyMedium: TextStyle(
        color: AppColors.blackColor,
        fontSize: 16,
        height: 1.3,
        fontFamily: "Cairo",
        fontWeight: FontWeight.w400
      ),
    ));
