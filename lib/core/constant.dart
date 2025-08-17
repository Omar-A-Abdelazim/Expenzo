import 'package:flutter/material.dart';

class SizeConstants {
  static double? screenWidth;
  static double? screenHeight;

  void init(BuildContext context) {
    screenWidth = MediaQuery.of(context).size.width;
    screenHeight = MediaQuery.of(context).size.height;
  }
}

const kMainColor = Color(0xFF4BC355);
const kSecondaryColor = Color(0xFFEEEEEE);
const kTextColor = Color(0xFF333333);
const kDotsColor = Color(0xFFDDDDDD);
const kMonthsAfter = Color(0xFFBDBDBD);

const kTitleWeight = FontWeight.w800;
const kSubtitleWeight = FontWeight.w500;
const kDateWeight = FontWeight.w500;
const kExpenseWeight = FontWeight.w600;
const kButtonsWeight = FontWeight.w500;

const kOnboardingFamily = 'PlusJakartaSans';
