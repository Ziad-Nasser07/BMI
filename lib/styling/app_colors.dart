
import 'package:flutter/material.dart';

/// Professional palette for a BMI calculator.
/// Old variable names are kept, so existing screens keep compiling.
class AppColors {
AppColors._();

// ===== Core (same names as before) =====
static const Color bgColor             = Color(0xFFF6F8FC);
static const Color primaryColor        = Color(0xFF2F6BFF);
static const Color secondaryColor      = Color(0xFF667085);
static const Color blackTxtColor       = Color(0xFF101828);
static const Color greyColor           = Color(0xFF98A2B3);
static const Color whiteColor          = Color(0xFFFFFFFF);
static const Color txtFieldFillColor   = Color(0xFFF9FAFC);
static const Color txtFieldStrokeColor = Color(0xFFE4E9F2);
static const Color iconColor           = Color(0xFF667085);

// ===== Extras =====
static const Color primaryDark   = Color(0xFF1B4FD8);
static const Color primarySoft   = Color(0xFFE8EFFF);
static const Color accentColor   = Color(0xFF00C2A8);
static const Color surfaceColor  = Color(0xFFFFFFFF);
static const Color dividerColor  = Color(0xFFEDF0F6);
static const Color textOnPrimary = Color(0xFFFFFFFF);
static const Color shadowColor   = Color(0x140F172A);

// ===== BMI categories =====
static const Color bmiUnderweight = Color(0xFF3B82F6);
static const Color bmiNormal      = Color(0xFF12B76A);
static const Color bmiOverweight  = Color(0xFFF79009);
static const Color bmiObese       = Color(0xFFF04438);

// ===== Feedback =====
static const Color successColor = Color(0xFF12B76A);
static const Color warningColor = Color(0xFFF79009);
static const Color errorColor   = Color(0xFFF04438);
static const Color infoColor    = Color(0xFF3B82F6);

// ===== Gradient for header / hero card =====
static const LinearGradient primaryGradient = LinearGradient(
begin: Alignment.topLeft,
end: Alignment.bottomRight,
colors: [Color(0xFF2F6BFF), Color(0xFF00C2A8)],
);

// ===== Color for a BMI result =====
static Color forBmi(double bmi) {
if (bmi < 18.5) return bmiUnderweight;
if (bmi < 25)   return bmiNormal;
if (bmi < 30)   return bmiOverweight;
return bmiObese;
}
}
