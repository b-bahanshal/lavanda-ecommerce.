// ignore_for_file: must_be_immutable, file_names

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:lavanda/core/theme/app_colors.dart';
import 'package:lavanda/feature/model/dark_mode_provider.dart';

class CustomSearchTextField extends StatelessWidget {
  CustomSearchTextField({
    super.key,
    required this.hint,
    this.suffixIcon,
    this.prefixIcon,
    // this.onTapSuffixIcon,
    this.onChanged,
    // this.obscureText = false,
    // this.validater,
    this.filled = false,
    this.enabled = false,
    this.controller,
    this.initialValue,
    // this.onEditingComplete,
  });

  String hint;
  IconData? suffixIcon;
  IconData? prefixIcon;
  // VoidCallback? onTapSuffixIcon;
  // bool obscureText;
  bool filled;
  bool enabled;
  String? initialValue;
  TextEditingController? controller;
  // Function()? onEditingComplete;

  // String? Function(String?)? validater;
  Function(String)? onChanged;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 40.h,

      // width: 250.w,
      child: TextFormField(
        initialValue: initialValue,
        // validator: validater,
        // obscureText: obscureText,
        onChanged: onChanged,
        controller: controller,
        // onEditingComplete: onEditingComplete,
        // keyboardType: TextInputType.phone,
        textAlign: TextAlign.start,
        decoration: InputDecoration(
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10).r,
            borderSide: const BorderSide(color: AppColors.background),
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10).r,
            borderSide: const BorderSide(color: Colors.deepOrangeAccent),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10).r,
            borderSide: const BorderSide(color: AppColors.backgroundColor),
          ),
          hintText: hint,
          hintStyle: TextStyle(
            fontFamily: "Cairo",
            fontSize: 13.sp,
            // fontWeight: FontWeight.w500,
            color: AppColors.subTitle,
          ),
          suffixIcon: Icon(
            suffixIcon,
            color:
                Provider.of<UiProvider>(context).isDark
                    ? AppColors.backgroundColor
                    : AppColors.title,
            size: 20,
          ),

          // onPressed: onTapSuffixIcon,
          prefixIcon: Icon(prefixIcon, color: AppColors.subTitle),
          filled: filled,
          fillColor:
              Provider.of<UiProvider>(context).isDark
                  ? AppColors.backgroundColorDark
                  : AppColors.background.withOpacity(0.6),
          enabled: enabled,
        ),
      ),
    );
  }
}
