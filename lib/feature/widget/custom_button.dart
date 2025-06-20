// ignore_for_file: avoid_unnecessary_containers, must_be_immutable, unused_import, file_names

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:iconly/iconly.dart';
import 'package:provider/provider.dart';
import 'package:lavanda/core/theme/app_colors.dart';
import 'package:lavanda/feature/model/dark_mode_provider.dart';

class CustomButton extends StatelessWidget {
  CustomButton({
    super.key,
    required this.color,
    // required this.textColor,
    required this.text,
    required this.width,
    required this.height,
    // this.icon,
    required this.onTap,
  });

  String? text;
  Color? color;
  // Color? textColor;
  double? height;
  double? width;
  // IconData? icon;
  VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      highlightColor: Colors.transparent, // إزالة التأثير عند الضغط
      splashColor: Colors.transparent,
      child: Container(
        alignment: Alignment.center,
        height: height,
        width: width,
        padding: EdgeInsets.all(10),

        decoration: BoxDecoration(
          // boxShadow: [
          //   BoxShadow(
          //     color: AppColors.backgroundColor.withOpacity(
          //       0.5,
          //     ), // لون الظل مع الشفافية
          //     spreadRadius: 7, // مدى انتشار الظل
          //     blurRadius: 7, // مدى ضبابية الظل
          //     offset: const Offset(0, 10), // تحريك الظل أفقياً وعمودياً
          //   ),
          // ],
          color: color,
          border: Border.all(
            color:
                Provider.of<UiProvider>(context, listen: false).isDark
                    ? AppColors.background
                    : Colors.transparent,
          ),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Text(
          text!,
          // textAlign: TextAlign.center,
          style: Theme.of(context).textTheme.bodyLarge!.copyWith(
            color: AppColors.text,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}
