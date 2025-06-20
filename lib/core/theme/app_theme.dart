import 'package:flutter/material.dart';
import 'package:lavanda/core/theme/app_colors.dart';

class ThemeApp {
  // ===== LIGTH MODE =====
  static ThemeData lightMode = ThemeData(
    brightness: Brightness.light,
    primaryColor: AppColors.title,
    scaffoldBackgroundColor: AppColors.backgroundColor,
    iconTheme: const IconThemeData(
      color: AppColors.subTitle,
    ), // لون الأيقونات
    appBarTheme: const AppBarTheme(
      backgroundColor: AppColors.backgroundColor,
      iconTheme: IconThemeData(
        color: AppColors.title,
      ), // لون الأيقونات في AppBar
      titleTextStyle: TextStyle(color: AppColors.title, fontSize: 20),
    ),
    colorScheme: const ColorScheme.light(
      background: AppColors.backgroundColor,
      primary: AppColors.title,
      secondary: AppColors.subTitle,
    ),
  );

  // ===== DARK MODE =====
  static ThemeData darkMode = ThemeData(
    brightness: Brightness.dark,
    primaryColor: AppColors.titleDark,
    scaffoldBackgroundColor: AppColors.backgroundColorDark,
    iconTheme: const IconThemeData(
      color: AppColors.subTitleDark,
    ), // لون الأيقونات
    appBarTheme: const AppBarTheme(
      backgroundColor: AppColors.backgroundColorDark,
      iconTheme: IconThemeData(
        color: AppColors.backgroundDark,
      ), // لون الأيقونات في AppBar
      titleTextStyle: TextStyle(color: AppColors.backgroundDark, fontSize: 20),
    ),
    colorScheme: const ColorScheme.dark(
      background: AppColors.backgroundColorDark,
      primary: AppColors.titleDark,
      secondary: AppColors.subTitle,
    ),
  );
}
